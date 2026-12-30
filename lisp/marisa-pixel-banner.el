;;; marisa-pixel-banner.el --- 自适应尺寸的雾雨魔理沙 24-bit 半块字符 Banner -*- lexical-binding: t; -*-

;; 内置多档响应尺寸：large:60x17, medium:46x13, compact:32x9（由 marisa_halfblock_gen.py 自动生成）
;; 特性：根据当前窗口宽高（含 tmux 分屏缩放）自动挑选最合适档位并实时居中，
;;       窗口过小时自动降级为单行标题，保证下方文件/项目列表永不被挤出首屏。

(defconst my/marisa-halfblock-tiers
  '(
    (large 60 17
           (
            ()
            (("                            " nil nil) ("▄" "#5D4B36" nil) ("▀" "#705E41" "#6D563B") ("▀" "#7C6546" "#70583B") ("▄" "#5B4836" nil))
            (("                         " nil nil) ("▀" "#6C5339" nil) ("▀" "#604933" nil) ("▀" "#664E36" nil) (" " nil nil) ("▀" "#5B4834" nil) ("▄" "#57493A" nil) ("▄" "#6F6058" nil) ("▀" "#4D403C" "#555464") ("▀" "#4B4345" "#3D4054") ("▀" "#69543C" "#393943") ("▄" "#463D35" nil))
            (("                   " nil nil) ("▄" "#756245" nil) ("▀" "#594935" "#E6D08B") ("▄" "#705E40" nil) ("     " nil nil) ("▄" "#5F5443" nil) ("▄" "#9B8770" nil) ("▀" "#64584B" "#5C5860") ("▀" "#696163" "#2D303F") ("▀" "#3B3C4C" "#31323D") ("▀" "#2F303E" "#33333F") ("▀" "#2B2B37" "#1D1E2B") ("▀" "#2D2E3B" "#1D1E2A") ("▀" "#2E313F" "#31323C") ("▀" "#2E2D34" "#333442") ("▄" "#202230" nil) (" " nil nil) ("▀" "#8B744F" "#746244"))
            (("                    " nil nil) ("▀" "#C1AA70" nil) ("     " nil nil) ("▄" "#7F6E56" nil) ("▀" "#C0A581" "#9E8A73") ("▀" "#404257" "#2B2F40") ("▀" "#393C4F" "#33333D") ("▀" "#3B3B48" "#3A3C49") ("▀" "#272735" "#2E303C") ("▀" "#292A38" "#191A26") ("▀" "#1D1F2B" "#1D1F2D") ("▀" "#1D1E2C" "#1B1F2C") ("▀" "#222433" "#161824") ("▀" "#1F202D" "#1D202D") ("▀" "#2B2B37" "#2D2E3B") ("▄" "#1B1C26" nil))
            (("                     " nil nil) ("▄" "#77664C" nil) ("   " nil nil) ("▄" "#584C41" nil) ("▀" "#6F6054" "#4C4647") ("▀" "#6B625E" "#353848") ("▀" "#353641" "#3F414C") ("▀" "#32343F" "#30313B") ("▀" "#2D2E3A" "#31323D") ("▀" "#2C2D3A" "#22232F") ("▀" "#252634" "#1A1C26") ("▀" "#1E2231" "#1E2131") ("  " nil nil) ("▀" "#161823" nil) ("▀" "#262A3A" "#1C1F2A") ("▀" "#292B38" "#11131E") ("▀" "#202230" nil) ("▀" "#201F27" "#171A27"))
            (("                 " nil nil) ("▀" "#72593B" "#5C4834") ("   " nil nil) ("▀" "#8D8164" nil) ("▀" "#665741" nil) (" " nil nil) ("▄" "#786850" nil) ("▀" "#6D5D50" "#806D5A") ("▀" "#33323A" "#3F3E48") ("▀" "#292C37" "#434248") ("▀" "#3F414D" "#3B3D48") ("▀" "#3A3C47" "#3C3E4A") ("▀" "#353740" "#2F303A") ("▀" "#30333D" "#282934") ("▀" "#1B1D28" "#1E202A") ("▀" "#1F222F" "#222635") ("▄" "#1B1E2E" nil) ("▄" "#575562" nil) ("▄" "#A8A2AE" nil) ("     " nil nil) ("▀" "#71583A" "#564432"))
            (("                " nil nil) ("▄" "#5A4733" nil) ("▀" "#685239" nil) ("  " nil nil) ("▄" "#58656D" nil) ("  " nil nil) ("▄" "#302C2F" nil) ("▀" "#7F6E5A" "#393132") ("▀" "#2E3240" "#1A1D2A") ("▀" "#4E4E55" "#24252F") ("▀" "#494547" "#565860") ("▀" "#383A43" "#B3B1B6") ("▀" "#32333C" "#B4B2B4") ("▀" "#272933" "#96949B") ("▀" "#282C35" "#40404B") ("▀" "#272934" "#12131E") ("▀" "#0F111B" "#2A2935") ("▀" "#62616E" "#ADA8B0") ("▀" "#C8C3CB" "#DCD9D8") ("▀" "#F7F5F4" "#EEEBEB") ("▀" "#5F5A65" "#4F4C5A") (" " nil nil) ("▀" "#4C5155" "#495259") ("▀" "#7B6849" nil) (" " nil nil) ("▀" "#624C34" nil) ("▄" "#594634" nil))
            (("               " nil nil) ("▀" "#766344" "#7D6746") ("▀" "#654F36" "#685237") ("▀" "#614E37" "#604E37") ("   " nil nil) ("▀" "#5B7776" nil) ("▀" "#415960" "#556A6E") ("▀" "#969283" "#D6CDBC") ("▀" "#989796" "#E4E2DF") ("▀" "#606168" "#F5F7EE") ("▀" "#424149" "#EAECE3") ("▀" "#828185" "#B3B0B6") ("▀" "#FFFFFC" "#C8C7CA") ("▀" "#F1F1E9" "#FCFCF2") ("▀" "#E9E7DF" "#D1CFCD") ("▀" "#BBB8B9" "#B1ABB6") ("▀" "#9B989E" "#B2ACB6") ("▀" "#E0DFDD" "#CFCACD") ("▀" "#ADA6B3" "#9B93A3") ("▀" "#C9C4CA" "#B1ABB7") ("▀" "#FFFFFC" "#AFA8B5") ("▀" "#BCBABD" "#A9A3B1") ("▀" "#4B5B5F" "#2A2B3C") ("▄" "#1C1F2E" nil) ("▄" "#151824" nil) ("▄" "#2F2929" nil) ("▀" "#604E3A" "#5A4938") ("▀" "#5F4B35" "#665137") ("▀" "#7C6947" "#836F49"))
            (("                " nil nil) ("▀" "#5E4934" nil) ("▄" "#6D573E" nil) ("▄" "#594C3C" nil) ("▄" "#6D5D4A" nil) ("▄" "#8A755E" nil) ("▀" "#4C4039" "#5D544B") ("▀" "#6D5E4F" "#594F46") ("▀" "#A7A5A1" "#282A32") ("▀" "#DFDEDC" "#43464D") ("▀" "#F0F0E9" "#64666B") ("▀" "#E9E9E4" "#727379") ("▀" "#C8C3CA" "#5F5F68") ("▀" "#A29DA9" "#8A8792") ("▀" "#F4F4ED" "#F8F7F2") ("▀" "#FBFBF0" "#B2ADB4") ("▀" "#D6D4D3" "#8D8599") ("▀" "#8C8496" "#918A99") ("▀" "#302C3F" "#292936") ("▀" "#3A3549" "#222331") ("▀" "#998FA3" "#363644") ("▀" "#ACA2B3" "#939097") ("▀" "#918B98" "#F8F5F0") ("▀" "#3C3A46" "#E6E5DF") ("▀" "#1E1D2F" "#ADA8AD") ("▀" "#444355" "#B9B1BC") ("▀" "#363749" "#CAC0C6") ("▀" "#1E1E2C" "#867D8C") ("▀" "#2B262E" "#181929") ("▀" "#131424" "#1F1F2D"))
            (("               " nil nil) ("▀" "#524946" "#171827") ("▀" "#91785F" "#39343D") ("▀" "#806B5E" "#373440") ("▀" "#77665B" "#232634") ("▀" "#5C514F" "#2B2F3B") ("▀" "#393740" "#30323D") ("▀" "#272B38" "#35363F") ("▀" "#2A2D37" "#3F424D") ("▀" "#3A3C44" "#383C45") ("▀" "#2B3038" "#35383F") ("▀" "#272B31" "#35383F") ("▀" "#24282F" "#31343B") ("▀" "#161A22" "#35393F") ("▀" "#2E3139" "#262A31") ("▀" "#72707B" "#191C25") ("▀" "#7B7586" "#A8A5AD") ("▀" "#C1BAC6" "#FEFEF8") ("▀" "#AAA7AC" "#B4B2B4") ("▀" "#1E1E2D" "#666173") ("▀" "#474656" "#BFB8C1") ("▀" "#777382" "#C0B9C2") ("▀" "#9A92A3" "#B4AAB2") ("▀" "#D7D4D2" "#A19AA6") ("▀" "#CAC5C7" "#85737A") ("▀" "#A39BA7" "#877B99") ("▀" "#817590" "#958CA3") ("▀" "#ADA2B5" "#514F64") ("▀" "#5A5668" "#211E2D") ("▀" "#181829" "#413530") ("▀" "#1A1924" nil))
            (("                " nil nil) ("▀" "#191A28" nil) ("▀" "#5A5965" "#A39BAC") ("▀" "#484756" "#CCC6CD") ("▀" "#2C2E3A" "#827F89") ("▀" "#333742" "#5A5B68") ("▀" "#3E424D" "#3E3F4D") ("▀" "#40444F" "#272934") ("▀" "#34373F" "#292D35") ("▀" "#34383F" "#262A33") ("▀" "#353940" "#23262F") ("▀" "#363A40" "#282B33") ("▀" "#2F343B" "#2B2E37") ("▀" "#12171F" "#50505B") ("▀" "#4B4C55" "#98949F") ("▀" "#D9D6D9" "#B3ADB8") ("▀" "#F0EFEA" "#B1ACB8") ("▀" "#E2DFDE" "#E7E5E3") ("▀" "#B9B2C0" "#655E76") ("▀" "#C7C0C5" "#413D5B") ("▀" "#796F93" "#796E74") ("▀" "#7B6A7A" "#A58666") ("▀" "#7B5D52" "#9F7949") ("▀" "#625864" "#795A3E") ("▀" "#636177" "#312C2F") ("▀" "#292736" nil) ("▀" "#231F26" nil) ("▀" "#5B4936" "#685039"))
            (("                  " nil nil) ("▀" "#63646D" nil) ("▀" "#C7C2CA" nil) ("▀" "#B4B0B7" nil) ("▀" "#B3AFB8" "#909096") ("▀" "#A09EA6" "#76747B") ("▀" "#7A7883" "#D2CFD4") ("▀" "#86848D" "#B6B4B9") ("▀" "#98979D" "#9C9B9C") ("▀" "#928F9A" "#C0BEC5") ("▀" "#C5C2C7" "#78767F") ("▀" "#D7D2D7" "#47484F") ("▀" "#AAA6AD" nil) ("▀" "#B7B2BF" nil) ("▀" "#383844" nil) ("▀" "#616266" nil) ("▀" "#32323F" nil) ("▀" "#37332F" "#9F815B") ("▀" "#AC8C5B" "#A0794F") ("▀" "#986B42" "#B19160") ("▀" "#976F46" "#BD955B") ("▀" "#93673E" "#8B5F3B") ("▀" "#956D45" "#875B38") ("▄" "#775537" nil))
            (("                    " nil nil) ("▄" "#A38958" nil) ("           " nil nil) ("▄" "#50545F" nil) ("▀" "#4C4850" "#585158") ("▀" "#9D794E" "#8A613C") ("▀" "#966940" "#825B3A") ("▀" "#D7B26C" "#98653A") ("▀" "#E0B166" "#A8713B") ("▀" "#965D30" "#9A7044") ("▀" "#885C3B" "#845D3C") ("▀" "#6A4A2F" "#725234") (" " nil nil) ("▀" "#6F5C42" nil))
            (("                       " nil nil) ("▀" "#4E3C2D" nil) (" " nil nil) ("▄" "#6D5439" nil) ("▄" "#5C4833" nil) ("▄" "#675137" nil) (" " nil nil) ("▄" "#5A4735" nil) ("▄" "#5C4935" nil) (" " nil nil) ("▄" "#634D36" nil) ("▄" "#604C33" nil) ("▀" "#5C412C" "#5C4A35") ("▀" "#8D5F38" "#6D4E32") ("▀" "#764F32" "#7C5232") ("▀" "#805938" "#855C39") ("▀" "#85603D" "#885F3B") ("▀" "#976E42" "#3C2D26") ("▀" "#42312B" nil))
            (("                            " nil nil) ("▀" "#5A4735" nil) ("▀" "#69543B" "#756144") ("▀" "#6A553C" "#836B49") ("▀" "#5B4936" nil))
            ()
            ))
    (medium 46 13
            (
             ()
             (("                   " nil nil) ("▄" "#624D36" nil) ("▄" "#574331" nil) ("▄" "#564431" nil) ("▀" "#755F40" nil) ("▀" "#775F40" nil) ("▄" "#54453B" nil) ("▄" "#4C4549" nil) ("▄" "#5D4C3B" nil))
             (("               " nil nil) ("▄" "#A79363" nil) ("▄" "#5D503C" nil) ("    " nil nil) ("▄" "#615648" nil) ("▄" "#6F6561" nil) ("▀" "#665850" "#3E3F4D") ("▀" "#534F59" "#2E303E") ("▀" "#383B4E" "#242430") ("▀" "#333442" "#232430") ("▀" "#403836" "#323542") ("▄" "#1F2230" nil) (" " nil nil) ("▄" "#736142" nil))
             (("               " nil nil) ("▀" "#AB9765" nil) ("▀" "#60523D" nil) ("   " nil nil) ("▀" "#74654E" "#907C62") ("▀" "#8B7D74" "#585456") ("▀" "#34394E" "#292C39") ("▀" "#333441" "#383945") ("▀" "#292A36" "#262734") ("▀" "#20212F" "#1C1E2C") ("▀" "#1D1E2D" "#181B27") ("▀" "#222330" nil) ("▀" "#292A36" "#282A39") ("▄" "#242530" nil))
             (("             " nil nil) ("▄" "#644E36" nil) ("  " nil nil) ("▄" "#80755B" nil) ("  " nil nil) ("▀" "#3D3734" "#645549") ("▀" "#574F4F" "#31313A") ("▀" "#41424C" "#353946") ("▀" "#30323D" "#3F414C") ("▀" "#2D2E39" "#353741") ("▀" "#22242F" "#22242E") ("▀" "#1E212F" "#1E202E") ("  " nil nil) ("▀" "#1B1E2A" nil) ("▀" "#1E1F2B" nil) ("▀" "#191B28" nil) ("▀" "#362E2B" nil) ("▄" "#624D35" nil))
             (("             " nil nil) ("▀" "#554433" "#534231") ("    " nil nil) ("▀" "#5B5044" "#4C4139") ("▀" "#75675A" "#242733") ("▀" "#46444C" "#36373F") ("▀" "#3A3A41" "#646369") ("▀" "#2D303C" "#76757C") ("▀" "#262832" "#53545D") ("▀" "#292B35" "#1E202B") ("▀" "#1D212D" "#090B17") ("▀" "#2A2C3B" "#8F8B95") ("▀" "#9E9AA4" "#F9F7F9") ("▀" "#76747C" "#928C93") (" " nil nil) ("▄" "#565654" nil))
             (("            " nil nil) ("▀" "#71593C" "#755C3D") ("▄" "#544433" nil) ("  " nil nil) ("▀" "#4B666A" nil) ("▀" "#4E5A5C" "#8B9188") ("▀" "#88837D" "#F6F1E7") ("▀" "#56565F" "#FBFDF5") ("▀" "#3E3E47" "#E1E1DC") ("▀" "#CBCAC9" "#B7B3BB") ("▀" "#FAF9F5" "#EFEFE8") ("▀" "#D4D1CF" "#E0DEDA") ("▀" "#838087" "#BBB5BE") ("▀" "#ADABAE" "#B2ADB4") ("▀" "#BAB3BD" "#938B9C") ("▀" "#E5E3E2" "#B3ABBA") ("▀" "#CECACB" "#AAA3B2") ("▀" "#515E63" "#2C2C3D") ("▄" "#0F1020" nil) ("▄" "#191923" nil) ("▄" "#3E332B" nil) ("▀" "#715A3D" "#69543C"))
             (("           " nil nil) ("▄" "#27252C" nil) ("▄" "#6E5D4E" nil) ("▄" "#7F6A58" nil) ("▄" "#736254" nil) ("▀" "#4F453E" "#605551") ("▀" "#625344" "#37383F") ("▀" "#62584E" "#323339") ("▀" "#828588" "#242831") ("▀" "#B7B7B6" "#282C33") ("▀" "#B7B6B8" "#272B33") ("▀" "#948F9B" "#2C2F37") ("▀" "#EBEAE7" "#88868E") ("▀" "#DDDBD8" "#898293") ("▀" "#A29BAA" "#B7B0BC") ("▀" "#393547" "#41404D") ("▀" "#242334" "#333343") ("▀" "#7F7988" "#6E6A78") ("▀" "#BFB9BF" "#D2CED0") ("▀" "#908F92" "#E5E1DE") ("▀" "#686573" "#A59CAC") ("▀" "#898492" "#B8ACBF") ("▀" "#545160" "#7F7889") ("▀" "#191929" "#171727") ("▀" "#101323" nil))
             (("           " nil nil) ("▀" "#181823" nil) ("▀" "#3D3740" "#161825") ("▀" "#36333E" "#878391") ("▀" "#222533" "#6D6B76") ("▀" "#282C39" "#383A47") ("▀" "#363843" "#343845") ("▀" "#3E424D" "#2C2F38") ("▀" "#393C44" "#282C34") ("▀" "#363A40" "#262A32") ("▀" "#35383F" "#262B32") ("▀" "#282D34" "#181C25") ("▀" "#191D26" "#595963") ("▀" "#BFBDC1" "#CFCAD0") ("▀" "#ECEBE7" "#F1EEED") ("▀" "#7E7A86" "#BBB4C0") ("▀" "#BBB4BD" "#8B849A") ("▀" "#B4AAB9" "#796E83") ("▀" "#9E939E" "#8D6D55") ("▀" "#827481" "#675550") ("▀" "#877D98" "#35384A") ("▀" "#615C73" "#211D25") ("▀" "#2B2732" "#614C35") ("▀" "#302928" nil))
             (("             " nil nil) ("▀" "#55525F" nil) ("▀" "#B0ADB5" nil) ("▀" "#ADA9B1" nil) ("▀" "#8E8C96" "#7A7982") ("▀" "#6E6E78" "#929096") ("▀" "#5F6069" "#BAB7BD") ("▀" "#707078" "#969498") ("▀" "#77757F" "#A9A5AD") ("▀" "#AAA7AF" "#6A686F") ("▀" "#B8B3BB" nil) ("▀" "#9D98A6" nil) ("▀" "#74727A" nil) ("▀" "#595864" nil) ("▀" "#322E34" "#907450") ("▀" "#A4845C" "#AD8656") ("▀" "#9B7245" "#BE9962") ("▀" "#90663C" "#94663E") ("▀" "#625142" "#895C37") ("▄" "#564D3E" nil))
             (("               " nil nil) ("▀" "#5E4F36" nil) ("         " nil nil) ("▀" "#59535B" nil) ("▀" "#916C47" "#6C4B31") ("▀" "#A27748" "#875B38") ("▀" "#D9A85F" "#865733") ("▀" "#9B6739" "#946C44") ("▀" "#865D39" "#85603B"))
             (("                   " nil nil) ("▀" "#624D36" nil) ("▀" "#544331" nil) ("▀" "#534232" nil) ("▄" "#735D41" nil) ("▄" "#776042" nil) (" " nil nil) ("▀" "#51402D" nil) ("▀" "#594531" nil) ("▀" "#714E31" nil) ("▀" "#7A5537" nil) ("▀" "#7F5939" nil))
             ()
             ))
    (compact 32 9
             (
              (("               " nil nil) ("▄" "#574836" nil))
              (("               " nil nil) ("▄" "#4E4743" nil) ("▀" "#5E4D3A" "#4E4951") ("▀" "#50484A" "#323444") ("▀" "#4C413A" "#2F303D") ("▄" "#2E2C33" nil))
              (("          " nil nil) ("▀" "#766549" nil) ("▀" "#62553F" nil) ("  " nil nil) ("▀" "#7E6E5A" "#70655C") ("▀" "#58555F" "#2E323F") ("▀" "#2D303F" "#2E2F3A") ("▀" "#21222E" "#202230") ("▀" "#1C1E2B" nil) ("▀" "#262939" "#1A1C26") ("▀" "#222228" "#1D2030") ("▄" "#222026" nil))
              (("           " nil nil) ("▀" "#5E5648" nil) (" " nil nil) ("▀" "#4E443E" "#564E48") ("▀" "#3A3B45" "#3D3D46") ("▀" "#373946" "#3F404A") ("▀" "#2D2F39" "#2B2D38") ("▀" "#222431" "#080B17") ("▄" "#60616B" nil) ("▄" "#ADA8AE" nil))
              (("        " nil nil) ("▀" "#5B4A36" nil) ("  " nil nil) ("▄" "#3F4141" nil) ("▀" "#61615F" "#B2B1A7") ("▀" "#515057" "#F6F6EE") ("▀" "#626369" "#C9C6C9") ("▀" "#D9D8D7" "#E9E7E4") ("▀" "#9B999D" "#E6E3E0") ("▀" "#6E6D74" "#9D97A3") ("▀" "#C9C4CA" "#7C7687") ("▀" "#E0DCDD" "#B6AEBB") ("▀" "#4F575E" "#53505E") ("▄" "#222331" nil) ("▄" "#423B3B" nil) ("▀" "#5E4D37" "#4F4235"))
              (("        " nil nil) ("▀" "#423835" "#322E36") ("▀" "#675544" "#524D57") ("▀" "#5B5148" "#2B2D39") ("▀" "#4E4541" "#2A2F3C") ("▀" "#3D3D42" "#2F333D") ("▀" "#575A60" "#25282F") ("▀" "#52535B" "#181D24") ("▀" "#8E8D93" "#1A1D27") ("▀" "#B6B0BA" "#D1CFD1") ("▀" "#5B5766" "#BDBABE") ("▀" "#232332" "#A09AAC") ("▀" "#ABA6AE" "#9F94A0") ("▀" "#CECACA" "#897D88") ("▀" "#AAA0B0" "#69647F") ("▀" "#7E7A8E" "#473E44") ("▀" "#0D0F22" nil))
              (("         " nil nil) ("▀" "#767481" nil) ("▀" "#8E8C97" "#535054") ("▀" "#666773" "#706E75") ("▀" "#4C4E57" "#8B8A93") ("▀" "#50525A" "#88878E") ("▀" "#5C5D66" "#87848C") ("▀" "#8E8C95" "#595960") ("▀" "#BBB6BE" nil) ("▀" "#96949D" nil) ("▀" "#615B68" "#7E6445") ("▀" "#947359" "#C1995D") ("▀" "#775940" "#A37143") ("▀" "#373439" "#6E5139"))
              (("                  " nil nil) ("▀" "#805C3F" "#59422F") ("▀" "#AC7D48" "#6F4A30") ("▀" "#A87746" "#725235") ("▀" "#654832" nil))
              (("               " nil nil) ("▀" "#574736" nil) ("▀" "#594938" nil))
              ))
    )
  "按从大到小排列的响应档位列表：(NAME COLS ROWS RLE-ROWS)。")

(defvar-local my/marisa--banner-bounds nil
  "记录当前 *dashboard* 中半块 Banner 的 (START . END) 标记区间，用于窗口缩放时原地重绘。")

(defvar-local my/marisa--last-window-size nil
  "记录上次渲染时的 (WIN-WIDTH . WIN-HEIGHT)，避免无效重绘。")

(defun my/marisa--pick-tier (win-w win-h)
  "根据当前窗口宽 WIN-W 与高 WIN-H 自动选择最合适的半块字符档位。"
  ;; 为下方列表预留 12 行，两侧各留 4 列呼吸感（22 行小分屏也能完整显示 compact 档）
  (let ((max-cols (- win-w 8))
        (max-rows (- win-h 12)))
    (seq-find (lambda (tier)
                (and (<= (nth 1 tier) max-cols)
                     (<= (nth 2 tier) max-rows)))
              my/marisa-halfblock-tiers)))

(defun my/marisa-insert-halfblock-banner (&optional win)
  "在当前光标处按窗口 WIN 尺寸自适应插入居中魔理沙半块 Banner，返回 (START . END)。"
  (let* ((w (or win (get-buffer-window (current-buffer)) (selected-window)))
         (win-w (window-body-width w))
         (win-h (window-body-height w))
         (tier (my/marisa--pick-tier win-w win-h))
         (start (point-marker)))
    (setq my/marisa--last-window-size (cons win-w win-h))
    (if tier
        (let* ((banner-w (nth 1 tier))
               (rows (nth 3 tier))
               (pad (make-string (max 0 (/ (- win-w banner-w) 2)) ?\s)))
          (dolist (row rows)
            (insert pad)
            (dolist (seg row)
              (let* ((txt (nth 0 seg))
                     (fg  (nth 1 seg))
                     (bg  (nth 2 seg))
                     (face (append (when fg (list :foreground fg))
                                   (when bg (list :background bg)))))
                (if face
                    (insert (propertize txt 'face face))
                  (insert txt))))
            (insert "\n")))
      (let* ((title "* K I R I S A M E   M A R I S A *")
             (pad (make-string (max 0 (/ (- win-w (length title)) 2)) ?\s)))
        (insert pad (propertize title 'face '(:foreground "#F4CF65" :weight bold)) "\n")))
    (let ((end (point-marker)))
      (set-marker-insertion-type end t)
      (cons start end))))

(defun my/dashboard-resize-halfblock-banner (&optional frame)
  "终端或 tmux 分屏缩放时，自动重选合适档位并原地重绘 *dashboard* 顶部 Banner。"
  (when-let* ((buf (get-buffer dashboard-buffer-name))
              (win (get-buffer-window buf (or frame t))))
    (with-current-buffer buf
      (when (and my/marisa--banner-bounds
                 (not (display-graphic-p (window-frame win))))
        (let ((cur-size (cons (window-body-width win) (window-body-height win))))
          (when (not (equal cur-size my/marisa--last-window-size))
            (let ((inhibit-read-only t)
                  (start (car my/marisa--banner-bounds))
                  (end   (cdr my/marisa--banner-bounds)))
              (when (and (marker-position start) (marker-position end))
                (save-excursion
                  (delete-region start end)
                  (goto-char start)
                  (setq my/marisa--banner-bounds
                        (my/marisa-insert-halfblock-banner win)))))))))))

(defun my/dashboard-replace-with-halfblock-banner ()
  "将 *dashboard* 中的占位 Banner 替换为自适应 24-bit 魔理沙半块字符画。"
  (when (get-buffer dashboard-buffer-name)
    (with-current-buffer dashboard-buffer-name
      (let ((inhibit-read-only t))
        (save-excursion
          (goto-char (point-min))
          (when (re-search-forward "MARISA_HALFBLOCK_PLACEHOLDER" nil t)
            (delete-region (line-beginning-position)
                           (min (point-max) (1+ (line-end-position))))
            (setq my/marisa--banner-bounds
                  (my/marisa-insert-halfblock-banner))
            ;; 挂载当前 Buffer 的窗口变更监听，并延迟 50ms 按真实终端尺寸二次对齐
            (add-hook 'window-configuration-change-hook
                      #'my/dashboard-resize-halfblock-banner nil t)
            (run-with-timer 0.05 nil #'my/dashboard-resize-halfblock-banner)))))))

(add-hook 'window-size-change-functions #'my/dashboard-resize-halfblock-banner)

(provide 'marisa-pixel-banner)
;;; marisa-pixel-banner.el ends here
