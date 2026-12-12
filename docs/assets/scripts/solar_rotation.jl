# ============================================================
# solar_rotation.jl
# 日震学で求めた太陽内部の自転角速度 Ω(r, θ) を描く
#
# データ：R. Howe (2023), "Mean solar rotation profile from GONG
#         splittings 1995-2009", Zenodo, doi:10.5281/zenodo.8171573
#         ライセンス CC BY 4.0（出典を明記すれば改変・再配布可）
#   GONG の回転分離 (rotational splitting) を 2 次元 RLS 法で逆解析した
#   結果を 1995–2009 年で平均したもの。解析の詳細は
#   Howe et al. (2005), ApJ 634, 1405 を参照
#
# ファイル形式：
#   '#' で始まる行はコメント
#   各行 4 列：余緯度 [rad]、r/R☉、Ω/2π [nHz]、誤差 [nHz]
#   北半球 (余緯度 0〜π/2) のみ。南北対称な分離係数から求めた解なので、
#   南半球は北半球の鏡映になる
#
# 出力：
#   solar_rotation_map.png/svg      子午面内の Ω/2π
#   solar_rotation_profiles.png/svg 各緯度での Ω/2π の動径分布
# ============================================================
using Plots
using Printf
using Downloads

const URL  = "https://zenodo.org/records/8171573/files/avgong1995-2009rls.txt?download=1"
const FILE = "avgong1995-2009rls.txt"

# ---------- 設定 ----------
const RMIN   = 0.5      # これより内側は逆解析の信頼性が低いので描かない
const ERRMAX = 10.0     # 誤差がこれ [nHz] を超える点は描かない
const MIRROR = false     # true なら南半球に鏡映して半円で描く
const RBCZ   = 0.713    # 対流層の底 (r/R☉)
const NGRID  = 401      # 補間に使う直交格子の分割数

# ---------- 読み込み ----------
# (余緯度, 半径) の 2 次元格子に並べ替える
function read_rotation(path)
    rows = NTuple{4,Float64}[]
    for line in eachline(path)
        s = strip(line)
        (isempty(s) || startswith(s, "#")) && continue
        v = parse.(Float64, split(s))
        length(v) == 4 && push!(rows, (v[1], v[2], v[3], v[4]))
    end

    key(x) = round(x; digits = 6)
    θs = sort(unique(key.(getindex.(rows, 1))))
    rs = sort(unique(key.(getindex.(rows, 2))))
    jθ = Dict(t => j for (j, t) in enumerate(θs))
    ir = Dict(r => i for (i, r) in enumerate(rs))

    Ω = fill(NaN, length(rs), length(θs))
    σ = fill(NaN, length(rs), length(θs))
    for (t, r, w, e) in rows
        i, j = ir[key(r)], jθ[key(t)]
        Ω[i, j] = w
        σ[i, j] = e
    end
    nmiss = count(isnan, Ω)
    nmiss > 0 && @warn "格子に欠けている点が $(nmiss) 個あります（半径の値がブロックごとに違う可能性）"
    return rs, θs, Ω, σ
end

# ---------- (r, θ) 格子上での双線形補間 ----------
function interp_rθ(rs, θs, F, r, θ)
    (r < rs[1] || r > rs[end] || θ < θs[1] || θ > θs[end]) && return NaN
    i  = clamp(searchsortedlast(rs, r), 1, length(rs) - 1)
    j  = clamp(searchsortedlast(θs, θ), 1, length(θs) - 1)
    tr = (r - rs[i]) / (rs[i+1] - rs[i])
    tθ = (θ - θs[j]) / (θs[j+1] - θs[j])
    return (1 - tr) * (1 - tθ) * F[i, j]   + tr * (1 - tθ) * F[i+1, j] +
           (1 - tr) * tθ       * F[i, j+1] + tr * tθ       * F[i+1, j+1]
end

# 子午面内の点 (x, z) での値。x = r sinθ (自転軸からの距離)、z = r cosθ
function meridional_value(rs, θs, F, x, z)
    r = hypot(x, z)
    (r < RMIN || r > 1.0) && return NaN
    θ = atan(x, z)                     # 余緯度 0〜π
    θ > π / 2 && (θ = π - θ)           # 南半球は北半球の鏡映
    return interp_rθ(rs, θs, F, r, θ)
end

# ---------- データの準備 ----------
isfile(FILE) || Downloads.download(URL, FILE)
rs, θs, Ω, σ = read_rotation(FILE)

@printf("格子：半径 %d 点 (%.3f–%.4f R☉)、余緯度 %d 点 (%.2f°–%.2f°)\n",
        length(rs), first(rs), last(rs), length(θs), rad2deg(first(θs)), rad2deg(last(θs)))

Ωm = copy(Ω)
Ωm[σ .> ERRMAX] .= NaN                 # 誤差の大きい点を除く

# 参考：表面での赤道・高緯度の自転周期
nHz_to_days(f) = 1 / (f * 1e-9) / 86400
isurf = argmin(abs.(rs .- 0.99))
jeq   = argmin(abs.(θs .- π / 2))
j60   = argmin(abs.(θs .- deg2rad(30)))      # 緯度 60°
@printf("r = %.3f R☉ の Ω/2π：赤道 %.1f nHz (%.1f 日)、緯度 60° %.1f nHz (%.1f 日)\n",
        rs[isurf], Ω[isurf, jeq], nHz_to_days(Ω[isurf, jeq]),
        Ω[isurf, j60], nHz_to_days(Ω[isurf, j60]))

# ---------- 図 1：子午面内の自転角速度 ----------
gr()
xs = range(0, 1; length = NGRID)
zs = MIRROR ? range(-1, 1; length = 2NGRID - 1) : range(0, 1; length = NGRID)
Z  = [meridional_value(rs, θs, Ωm, x, z) for z in zs, x in xs]

zfin  = filter(isfinite, Z)
clims = (floor(minimum(zfin) / 10) * 10, ceil(maximum(zfin) / 10) * 10)

p1 = heatmap(xs, zs, Z;
    color          = :turbo,
    clims          = clims,
    colorbar_title = "Ω/2π [nHz]",
    aspect_ratio   = :equal,
    xlims          = (0, 1.02),
    ylims          = MIRROR ? (-1.02, 1.02) : (0, 1.02),
    xlabel         = "r sinθ / R☉",
    ylabel         = "r cosθ / R☉",
    framestyle     = :box,
    size           = MIRROR ? (560, 800) : (700, 600),
    title          = "Solar internal rotation (GONG 1995–2009)")
contour!(p1, xs, zs, Z; levels = clims[1]:10:clims[2], color = :black, lw = 0.5,
         colorbar_entry = false)

# 対流層の底と表面の円弧
φ = MIRROR ? range(0, π; length = 200) : range(0, π / 2; length = 200)
plot!(p1, RBCZ .* sin.(φ), RBCZ .* cos.(φ); color = :white, ls = :dash, lw = 1.2, label = "")
plot!(p1, sin.(φ), cos.(φ); color = :black, lw = 1.0, label = "")
plot!(p1, RMIN .* sin.(φ), RMIN .* cos.(φ); color = :black, lw = 1.0, label = "")

savefig(p1, "solar_rotation_map.png")
savefig(p1, "solar_rotation_map.svg")

# ---------- 図 2：各緯度での動径分布 ----------
lats = [0, 15, 30, 45, 60, 75]
m    = rs .>= RMIN
p2 = plot(;
    xlabel     = "r / R☉",
    ylabel     = "Ω/2π [nHz]",
    xlims      = (RMIN, 1.0),
    legend     = :bottomleft,
    framestyle = :box,
    size       = (700, 500),
    title      = "Rotation rate vs radius (GONG 1995–2009)")
for λ in lats
    j = argmin(abs.(θs .- deg2rad(90 - λ)))
    plot!(p2, rs[m], Ω[m, j];
          ribbon    = σ[m, j],
          fillalpha = 0.25,
          lw        = 1.5,
          label     = @sprintf("%.0f°", 90 - rad2deg(θs[j])))
end
vline!(p2, [RBCZ]; color = :gray, ls = :dash, label = "")

savefig(p2, "solar_rotation_profiles.png")
savefig(p2, "solar_rotation_profiles.svg")

println("solar_rotation_map.png, solar_rotation_profiles.png を保存しました")
