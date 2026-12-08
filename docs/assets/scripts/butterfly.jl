# ============================================================
# butterfly.jl
# 太陽黒点の蝶形図を bflydata.txt から描く
#
# データ：NASA/MSFC (D. Hathaway), Royal Greenwich Observatory – USAF/NOAA
#   https://solarscience.msfc.nasa.gov/greenwch/bflydata.txt
#
# ファイル形式：
#   各カリントン自転について
#     1 行目    ：カリントン自転番号
#     続く 5 行 ：10 個ずつ、計 50 個の黒点面積
#   面積の単位  ：太陽半球の 100 万分の 1 (μHem)
#   緯度ビン    ：sin(緯度) で等間隔の 50 個、南 (-90°) → 北 (+90°) の順
#   1977 年以降の USAF/NOAA データには 1.4 倍の補正が適用済み
# ============================================================
using Plots
using Downloads

const URL  = "https://solarscience.msfc.nasa.gov/greenwch/bflydata.txt"
const FILE = "bflydata.txt"
const NBIN = 50

# ---------- 読み込み ----------
# 空白・カンマ・改行で区切って整数の列にし、(1 + NBIN) 個ずつのブロックに分ける
function read_bflydata(path)
    tokens = split(read(path, String), [' ', ',', '\n', '\r', '\t']; keepempty = false)
    vals   = parse.(Int, tokens)

    nblk = length(vals) ÷ (NBIN + 1)
    if length(vals) % (NBIN + 1) != 0
        @warn "末尾に不完全なブロックがあるため無視します"
    end

    rot  = zeros(Int, nblk)
    area = zeros(Float64, NBIN, nblk)
    for b in 1:nblk
        i0 = (b - 1) * (NBIN + 1)
        rot[b]     = vals[i0 + 1]
        area[:, b] = vals[i0+2:i0+NBIN+1]
    end
    all(diff(rot) .== 1) || @warn "カリントン自転番号が連続していません"
    return rot, area
end

# ---------- カリントン自転番号 → 西暦年（小数） ----------
# 自転 n の開始時刻 (JD) の近似式（Meeus）。周期項（0.2 日程度）は省略
carrington_jd(n)   = 2398140.2270 + 27.2752316 * n
carrington_year(n) = 2000 + (carrington_jd(n) - 2451545.0) / 365.25

# ---------- データの準備 ----------
isfile(FILE) || Downloads.download(URL, FILE)
rot, area = read_bflydata(FILE)
area[area .< 0] .= NaN                         # 負の値があれば欠測として扱う

year = carrington_year.(rot .+ 0.5)            # 各自転の中央の時刻

# 緯度ビンの中心（sin(緯度) で等間隔 = 等面積）
s_edge = range(-1, 1; length = NBIN + 1)
s_cent = (s_edge[1:end-1] .+ s_edge[2:end]) ./ 2

# 1 つの緯度帯の面積 = 半球の 2/NBIN 倍 = 4×10^4 μHem
strip  = 1e6 * 2 / NBIN
pct    = 100 .* area ./ strip                  # 緯度帯の面積に対する黒点面積の割合 [%]
logpct = map(x -> x > 0 ? log10(x) : NaN, pct) # 黒点のないビンは空白にする

total  = vec(sum(area; dims = 1))              # 全ビンの和 = 全球の黒点面積 [μHem]

# ---------- 蝶形図 ----------
gr()
latmax    = 50                                 # 表示する緯度範囲 ±latmax°
lat_ticks = -40:20:40
lat_label = [l == 0 ? "EQ" : string(abs(l), "°", l < 0 ? "S" : "N") for l in lat_ticks]

p = heatmap(year, s_cent, logpct;
    color          = cgrad(:inferno; rev = true),
    clims          = (-2, 1),                  # 0.01% 〜 10%
    colorbar_title = "log10 (% of strip area)",
    xlabel         = "Year",
    ylabel         = "Latitude (equal-area scale)",
    xlims          = extrema(year),
    xticks         = 1870:10:2030,
    ylims          = (sind(-latmax), sind(latmax)),
    yticks         = (sind.(lat_ticks), lat_label),
    framestyle     = :box,
    size           = (1200, 450),
    left_margin    = 5Plots.mm,
    bottom_margin  = 5Plots.mm)
hline!(p, [0.0]; color = :gray, lw = 0.5, ls = :dash, label = "")

savefig(p, "butterfly.png")
savefig(p, "butterfly.svg")

# ---------- （参考）全球の黒点面積の時間変化 ----------
q = plot(year, total;
    color         = :black,
    lw            = 0.8,
    legend        = false,
    xlabel        = "Year",
    ylabel        = "Sunspot area [μHem]",
    xlims         = extrema(year),
    xticks        = 1870:10:2030,
    framestyle    = :box,
    size          = (1200, 300),
    left_margin   = 5Plots.mm,
    bottom_margin = 5Plots.mm)

savefig(q, "sunspot_area.png")

println("自転 $(first(rot))–$(last(rot)) ",
        "($(round(first(year); digits = 1))–$(round(last(year); digits = 1)) 年) を描画しました")
