local function f1(byte, char, concat, p1)
  local v1 = {}

  return function(key)
    local v2 = v1[key]

    if v2 == nil then
      local v3 = p1[key]
      local v4 = #v3[1]
      local v5 = {}

      for i = 1, v4 do
        v5[i] = char((byte(v3[1], i) - v3[2] - i * v3[3]) % 256)
      end

      v2 = concat(v5)
      v1[key] = v2
    end

    return v2
  end
end

local v6 = f1(string.byte, string.char, table.concat, {
  {
    '\216"7\181\187$)\177\2498t\190\181C\136\188\1H\143\202\209\7y\215\14R\150\188\0254', 59,
    66,
  },
  { "\3\251\204\192\136qN", 215, 220 }, { "\168\21X\135\227:\136\197\tU", 12, 74 },
  { "\181\236\247\29\rKf\132\156\148\191\229\2\14!<", 71, 25 },
  { "\187g\11\1606\201`\12\150.\182p\4\160(\199^", 208, 153 },
  { "C&\244\184\139S\15ܩ", 33, 203 }, { "\206\193\127O(ݿ\156p3\253\207", 170, 208 },
  { "\210j\227_\230V\214J", 11, 123 }, { "\204Ĳ\146\132jT=\3\252\240۵\150\127", 145, 231 },
  { "\133=\201Q\192^\247\135\6\140\26", 177, 140 }, { "\221Q\156\215\1w\179", 82, 72 },
  { "\206*|\199\17F\154\2043n\196", 47, 73 },
  { "\227c\215G\190\249b֎\248u\224`\210\1\180 \157\24F\253`\236M\1964\175\27", 7, 116 },
  { '"\21\5\238\229\208', 189, 242 }, { "\238\139\18\1494\183K\216", 250, 142 },
  { "ֿ\185", 164, 235 },
  { "v\2Y\25a\12S\t\1568\1690\176;\183\247\193D\215J\211\15\217X\228k\232k\185", 151, 132 },
  { "\127\31\138^\186yԞE\245z\21\169H\216,\16\1715\208$\2\1495\208a\248Z", 140, 152 },
  { "P\5#ɕ9\185\175\29%-\12\232\210", 11, 226 }, { "\174\213e}", 247, 84 },
  { "\22|\185\243;", 144, 64 }, { "ݩޛ\189\189\188\178\165\166", 129, 249 },
  { "uO\28\226\179\127", 68, 206 }, { "\157\141\\2", 130, 211 },
  { "\6\168'\174:\186", 43, 135 }, { "\17", 44, 160 }, { "\145\2555t", 12, 63 },
  { "\2425Pfw\139", 154, 22 }, { '"\205X\194Z\2120\2075\208Q', 97, 128 },
  { "[$\187Y\243", 126, 154 },
  { "\148\3\152\0\145\16\129\15\131\253R\198E\201J\201B\200A\199D\193C", 163, 127 },
  { "È\24\164I\226t\7", 227, 152 }, { "JjU<<0\29\11\236\252\239綺\190\179", 15, 243 },
  { "Bu\141\162", 214, 24 },
  { "\238߲v0\15\238\190gT\6\227\201uU.\240\159\139`/\0\193va9\8", 218, 206 },
  { "\15\234\167U\249\194\139EدK\18\226", 17, 184 }, { "\165\150\144", 113, 226 },
  { "g\31\179U", 130, 154 }, { "\186\170m<\17", 159, 206 },
  { "'\157\19z\2123\161\255D\2092\162\7]\207", 114, 101 }, { "\224ϲ\145_>\n\251ۯ", 178, 220 },
  { "\235\198r\27ғ+\234\169f\n", 233, 180 }, { "n<ނ", 139, 162 },
  { ":V:>\n\8\254\240\211\200¶", 9, 239 }, { "\134\226\6JG\168\208\252", 21, 47 },
  { "\142\3\127", 185, 111 }, { "\253h\198\4;\152\245C", 111, 76 },
  { "\211\242\16\18!9!^a", 113, 15 }, { "NM\181\165\250*e\142\190\234\0110d\153", 191, 44 },
  { "\196]\1852\151", 17, 109 }, { "\182\235\250", 104, 10 },
  { "\130\159\159\135\135w", 72, 247 }, { "f\170\4u\195\16\\\166", 193, 80 },
  { "\204l\18\234\153A\228\157", 203, 172 }, { "\132\188\222\243\5", 21, 28 },
  { "0\2025\1858", 96, 124 }, { "8\133\186\233\22", 178, 51 }, { "\4\7\240\195", 222, 224 },
  { "N\238b\246r\246r\3", 120, 131 },
  { "\171\161wG0\252\217}wE-\225ܫ\129G$\207ɗ\127%+\239ͨ|", 146, 213 },
  { "\241~\21h\255\140\11x\253z\230x\3\134\245\130\2", 31, 127 }, { "\17Rh", 186, 22 },
  { "\217\247\14\t\3", 127, 20 }, { "\234^\190\18@\129", 63, 91 }, { "n_", 22, 235 },
  { "e>\243\165M\12\176s\23\172\1402", 113, 178 }, { "\157\147\242\217%N\127\159", 23, 35 },
  { "\28\224\128", 67, 151 }, { "\197#a\156", 68, 59 },
  { "8\248\186e\236\176`\18\200", 53, 175 }, { "\233\29Jc", 122, 33 }, { "\151\220", 18, 61 },
  { "5cp\140\165\170\149\197\231\213\12\28\30<", 220, 17 },
  { "\7@X\127\163\179\169\228\17", 163, 28 }, { "\208\234\233\223", 151, 245 },
  { "\163\26\127\247_\199", 227, 105 }, { "\157,\154\15a\254u", 227, 114 },
  { "$\161\245B\138\232\27d", 144, 81 }, { "ԧQ\244\146F\207t", 234, 167 },
  { "\131\130X'\241\209tQ", 109, 211 }, { "\24\198K\201B\209#\181", 83, 130 },
  { "\127\252\226P#\226\138#\207{2\201", 114, 170 }, { "\170\31q\198\30o\193\22v", 14, 84 },
  { "\12\191W\228\137\3\182Q\234~", 31, 152 }, { "\143_\20\175i\248\192p\30\199", 150, 173 },
  { "\27\20\245㤟\127TA\251\244\214", 239, 224 },
  { "\179\210\217\237\203\244\2\246\t\233\8\16", 97, 6 }, { "\161\133Q*ǻ\134V", 138, 203 },
  { "ʱ\127P,\221Ș]:\228͟", 168, 208 }, { "\173?\1844\187\14\172/\152 u\t\134", 224, 123 },
  { "\199\2$Iyo\188\224\t", 81, 36 }, { "\149R\247\169.\237\145*\219N#\194", 165, 164 },
  { "5_q\144y\173\198\197\227\195\5\17", 216, 17 }, { "\21\184C\2199\220s\243", 63, 138 },
  { "\1549\191H\220E\232p\237\130ْ\21", 192, 136 },
  { "\208=\145\232Jx\241O\147\246\27\162\243", 40, 86 },
  { "\7Ab\134\181\172\232\0241", 146, 35 }, { "\222\0202Ne", 111, 27 },
  { "\157\153}n\253\1\21\243", 110, 227 }, { "R\142\177\215\8\217\31u\149", 219, 37 },
  { "\211a\215Z{\28\170!", 18, 117 }, { "\246c\183\14pr\244c\187", 78, 86 },
  { "\255", 182, 220 }, { "\188\218\218\214", 94, 22 }, { "\196\22?a~\177", 91, 38 },
  { "_\240h\221=\185", 173, 111 }, { "x\204#b\185\0\\", 199, 78 }, { "_aNA7 #", 4, 244 },
  { "\182\141:\226", 190, 176 }, { "\172o.", 144, 187 }, { "\133\151{V;4", 92, 230 },
  { "\t$6@4GV", 171, 8 }, { "]k^9-\17\6\248", 36, 236 }, { "=k\132\148\162", 208, 22 },
  { "\233y\226n\206O", 37, 116 }, { "\236\1\247\216չ\164\150\136", 179, 240 },
  { "\157\144q8", 121, 215 }, { "\159\6I}\201\r", 31, 63 },
  { "a\254e\218X\197\244\137%\157\6\135\0", 168, 116 }, { "\142\220&^\180\249", 231, 70 },
  { "\143@\205K\225o\164S\229u", 197, 137 }, { "35", 201, 250 },
  { "#v\197\2T\168\250", 119, 75 }, { "S\168\229 `\143\208\2K\134", 197, 59 },
  { '"\18\254\216Զ\160\136uQ', 217, 232 }, { "\199\30y\184\0YO\201$\127\203", 41, 74 },
  { ">\242\162@\253\154W\5", 49, 172 }, { "\248\173c\14m;\11\179\\\15", 246, 171 },
  { "S*\253\190\165^8\7", 35, 207 }, { "\25m\172\251\241W\191\255@\139", 130, 67 },
  { "\200m\14\157O\221v\31", 202, 157 }, { "\20\146\228;\160\11\15\160\nx\202%\145", 100, 93 },
  { "\146\157\164\153\176\180\172\169\180\197", 46, 3 },
  { "\226\23>f/u\158ů\2428ar\155\180", 111, 32 }, { "L\223n\235\138\n\156/", 96, 139 },
  { "d=\20\174\161\157j=\16", 78, 208 }, { "\248Ѧi>\27齑", 198, 209 },
  { '\214T\163\254_\181"s\2130', 42, 92 }, { "\249b\199\26\140\239C\163", 55, 97 },
  { "k\175\220\15Qw\174\222\193\22h\160\198\15", 232, 49 },
  { "6\152\246B\175\252R\174\25", 123, 90 }, { "\27Rx\130\164\164\204\214\241\5", 197, 21 },
  { "'Os\133\179\213\234\11", 166, 32 }, { "!\15ٔg2\164\149uO", 26, 198 },
  { "\8ݮmF\r\238", 218, 205 }, { "t>\245\162_\25yN*\226", 109, 180 },
  { "\229\6\241\234\236ݐ\187\201ĵ\182\180Xq\145\141", 168, 248 },
  { "%x\216(\149\241", 85, 93 }, { "\172\165\139gS<\203\212\192\170", 118, 227 },
  { "\147W(龕j", 82, 206 }, { "\229\1516\203p\18Z&Ӏ\30", 246, 156 },
  { "\142\2219\133\2399\163\254", 194, 89 },
  { "\1y\2229\164\12\26\179\31\140\238\4\137\16o\2079", 76, 98 },
  { "5\170,\1585\158(\167", 67, 127 },
  { "5\182$\136\252m\132#\159\6}\155)\185!\138\253", 119, 107 },
  { "\tm\222?\194!\139\5", 40, 110 }, { "\183X\227\15\178W\208]\210T", 239, 128 },
  { "$", 230, 25 }, { "R\211a\223n\254\130\26\154'", 84, 139 },
  { "u\197\7J.\156\237+_\163\228\203,p\178", 231, 59 }, { "\206\19e\167\nN\164\251", 12, 79 },
  { "\209\0112O|\166v\192\237\24\6M\157\190\229\12", 90, 36 }, { "\167l>\0ӮzL\30", 101, 207 },
  { '\215g\208@\178"\161\3\130\249', 17, 114 }, { "\\I\0œP\207ǩd&\234\172}1\2\203", 83, 196 },
  { "\190V\231\127\17\187T", 176, 154 }, { "\243\155<\228", 213, 170 },
  { '\23>>ENUk"Qcs', 186, 9 }, { "\23\179H\228z\31\198k", 5, 158 },
  { "\145\177\170\170\172\172\187k\145\180\189\180\206", 59, 2 },
  { "y\8\144\31\168>\208h\238\151", 116, 145 }, { "k-\237\150T\5kB\22\208xC", 102, 179 },
  { "a\230d\233h\2x\12\137", 102, 135 }, { "\22Xt\173׫\0Jg\144", 155, 40 },
  { "\160:\205g\251\171A\209~\28", 144, 156 },
  { "\142 \139\253q\227d\134.\179#\163\202a\250k\221Y", 198, 116 },
  { "\143d2\7\214\194\138]@", 68, 215 }, { "\158t4יW", 161, 181 },
  { "\1610\137\240`\191\224n\245f\186-\156", 246, 102 }, { "\153h:\31\243", 92, 213 },
  { "X\190", 132, 108 }, { "\198v\5\155\234\165Y\247x\24\180", 235, 147 },
  { "\196\236\23Ny\163\212", 46, 46 }, { "h\224 \128r\229Q\167\2248\140", 219, 75 },
  { "ņJ\20褀", 150, 199 }, { "ǚW\247\182q˰x;\216", 205, 178 },
  { "\164V\11ׅN\241", 132, 184 },
  { "r\14\148\253\133\t,\219t\222f\230^\202V\196H\184I", 175, 123 },
  { "\8ҟ\132R\17\238\195", 208, 208 }, { ">\157\238@3\179\16d\176\230;", 161, 74 },
  { "K\232\136B؅*\185g", 64, 163 }, { "\29TV\17Grp\136", 205, 9 },
  { "\7\7\151\168\154wb;\29", 218, 223 }, { "\185\145T\15\236\169qG\11\216", 136, 202 },
  { "\226\224n~xW'\0\224", 183, 221 }, { '"\193K\205r\0\147\23\1648', 42, 145 },
  { "fD\178\162o;\235\168n\221͟U\28\211", 91, 189 }, { "\208\7)C\128\158\192\243\22", 64, 41 },
  { "R\240\30\200m\239l\219Q\137,\207A\208B", 135, 125 },
  { "7\223r\253\165G\230\128\12\159", 54, 154 }, { "b6\nȈ\t\244ܪb", 75, 197 },
  { "\30\30\t\236\241\210Ӿ\171", 197, 242 }, { "\237\rMw\163", 74, 49 },
  { "\187!Z\158\228 l\158\154\252i\170\237", 49, 65 },
  { "\225\144*\188g\r\166B\239\1443", 217, 161 }, { 'a\15\180H\135L\242\140"\167=', 136, 147 },
  { "'\1832\165.\171?\194B\183@\1979\190", 62, 130 }, { "s\207\11&o\154x\202/_\139", 1, 49 },
  { "\157\208\238\4+d\136\168", 17, 37 }, { "J\28ْ", 43, 190 }, { "\169\4N", 23, 77 },
  { "\\\174\202\244'I-{\178\216", 238, 41 }, { "u,\210j#\203", 103, 169 },
  { ")\1810", 70, 126 }, { "\222g\243\16\169C\1948\154\28\134\253", 28, 117 },
  { "\237,Zz\185\222&", 87, 49 }, { "\238\143\31\1617\215s", 246, 147 },
  { '"\144\218\1957\153\223\19M', 159, 65 }, { "\128w]5!\23\t\217\214\192\174\138l", 50, 233 },
  { "\145O\237\136ה\\\0", 176, 155 }, { "N\145\195\231#[\147\200", 180, 53 },
  { "\2413Q\14F\135\153\177\201", 154, 21 }, { "}4\218r\30Ԇ\22\195x\30\202v", 111, 169 },
  { "0\16ߠ\129F$\238", 249, 210 }, { "\133u^3\203\203Ԯ\142n", 90, 221 },
  { "-\1878\1676\1695\173'\1717\1807\186", 72, 128 },
  { "\239_\174\12g\174\185@\164\nY", 84, 83 }, { "JYWGQZ", 228, 1 },
  { "\138\231#n\182\234\226D\163\244", 2, 64 }, { "\\\30\207r/\235\145D\t", 67, 180 },
  { "^\6\147\23\135\23\143\20", 151, 131 }, { "\140\204\251\28S\138\198\249", 245, 50 },
  { "L\231q\237\146\r\1502", 90, 141 }, { "\255\19\248\240\232\235", 181, 246 },
  { "r\23\1711\221r\248\145*\206", 118, 151 },
  { "\29\196<\199R\232\31׃\3\138\21\163", 64, 137 }, { "\251(;", 149, 18 },
  { "\168\240'P\159\215\0<x\191\2300m\158\214\18Q", 9, 58 },
  { "\195\25@z\180\249\223K\144\217\6<\131", 55, 56 }, { "\152\146\128", 96, 240 },
  { "\206\235\247\245\25&$5Fb^\130~\158\162\175\205", 90, 15 },
  { "\231q\204:\168!;\202b\203:\169", 39, 108 },
  { "x%\193O\3\160.\207p\28\168K\246\1464\214", 116, 159 }, { "\2368c\149\128\211-a", 117, 47 },
  { "\2528c\128\179\236\31", 105, 46 }, { "qL\tӏa\31\225", 91, 195 },
  { "\177\245(M\151\197\2452", 22, 54 },
  { "\1Q\131\194\243:m\164\142\233M\130\189\248", 118, 56 },
  { "\190\156i(\12Ԟu8\12赈[", 137, 208 }, { "\192I\166\22\128", 25, 100 },
  { "\190\243\242\255\21\26\225\16AF^p", 109, 12 }, { "\141?\229\158Q\234\167S", 125, 173 },
  { "\222Βi:\178\163\145_*", 208, 203 }, { "(\205f\18\184D\235\1421\209", 37, 160 },
  { "6\244\134+\202\16ؗ/\192V\244\132", 90, 153 },
  { "\191\224\245\29?Gs\149\176\196\221\254\17", 64, 28 },
  { "\14FRq\138J\145\194\196\228\252\12\0164:V^\135", 184, 19 },
  { "9\225},\213d\28\189O\255\167", 51, 163 }, { "\143\150u_H", 82, 234 },
  { "]\2285\148\252Sl\253x\203)\134\160+\171\254", 186, 94 },
  { ";\183+\170(\1621\175", 73, 127 }, { "*g\156\220\27", 119, 64 },
  { "\194\241!E\31w\185\211\248\28", 70, 37 }, { "p\223F\184)\150\31|\249", 139, 114 },
  { "jI\245\172", 108, 180 }, { "\23{\169\229*^T\185\31R\144{\227@p", 151, 59 },
  { "\\\157\203\4)o\164", 188, 54 }, { "\202H\179)", 237, 115 },
  { "39\12\234u\128z]&\14", 14, 219 }, { "\197\t:v\158\238\18V", 34, 57 },
  { "\213ʒe:\5\224\161,&!\233\188", 188, 208 }, { "5p\158\216\25G\128", 150, 54 },
  { "\191\206\196", 144, 233 }, { "\234\162Az?\238u\7\152", 18, 146 },
  { "\147\175\210\226\245\0\22+", 23, 22 }, { "\2364O\127\163\209", 119, 39 },
  { "2%\11\6\245\238", 210, 242 },
  { "\178)\129\211\212+v\232f\189\3\24\130\249G\157\231", 31, 81 }, { "\28\220}\24", 64, 154 },
  { "\189\207\226\239", 79, 12 }, { "!\207V\204\17\171R\208V\208", 95, 129 },
  { "\162\248G\133\203\26`\174\240", 248, 73 }, { "\255\214q2ш9", 12, 172 },
  { "\138\3F\151\241:E\1887v\219\30y\206\197B\180\249", 245, 80 },
  { "\202j\238\152\22\187O", 206, 149 }, { '\136"\160D', 146, 143 },
  { "\156{>'\228ώm", 97, 212 }, { "\214֝qZ\25", 188, 212 },
  { "\178ơ\137\134Y\252\20\24\245\245ɾ", 132, 232 }, { "\141\234.\127\229!", 214, 81 },
  { "\169˵\168\145\148~ocb", 112, 243 }, { "\198\221", 69, 27 },
  { "\22[l\128\142\159e\153\216\224\250\t%>", 192, 19 }, { "b6\243", 57, 200 },
  { "\24849P\\u\139Gz\182\195\214\233", 167, 16 }, { '\186\148W"\244Ι', 139, 206 },
  { "\247*)+'&\218\253.&%'4/'67", 179, 1 }, { "%\20\234", 228, 223 },
  { "\231Dh\147\193\250!E\128\173", 120, 45 }, { "\236\171Q\246\188V\16", 219, 175 },
  { "*\252ÄJ\248rW?\246", 25, 191 }, { "\133['\5\210", 66, 213 },
  { '\164\138<\241\160R\185\161j"\206', 173, 180 }, { "\129:\2\190", 73, 196 },
  { "p\188\247&\24\158̽\24l\187", 229, 55 }, { "{\219J\173\18\148\234`", 156, 107 },
  { " \157\8_\203\25", 126, 95 }, { "́\2\134\4\133\187d\240z", 6, 131 },
  { "Z3\nãr", 36, 208 }, { "\205\247\250\8\7\202 \30\223\02869R", 128, 7 },
  { "\151tO\12\247\182\149", 93, 212 }, { "s,\178L\223e\247", 155, 145 },
  { "NX/\26\254ոU?<G&\4\239\215n", 37, 226 }, { "\177\168\140", 91, 239 },
  { "\30\135\211\nX\146\207\26a\162\241:", 145, 68 },
  { "\166\249/P\136\172\211\0112\27Q\154\241\28F}\177\148", 47, 46 }, { "Zi{", 231, 10 },
  { "\174\240\r2Ca\146\167\205\236", 62, 32 }, { '\160\152i)\184\161\138O"', 148, 203 },
  { "E\209", 98, 130 }, { "\nNkwR}\153\181", 178, 23 }, { "\173\ng", 244, 88 },
  { "\226\201~:\242\159P\16\209", 231, 184 },
  { "\15\255\187z3\239`A.\233\171i\28ә`", 14, 190 }, { "\168\190\221\11:", 10, 38 },
  { "\1906\146\220,", 20, 87 }, { "\224\164qM*\235Ө\129H\21", 148, 212 },
  { "\183Ǩ\143v", 144, 228 }, { "\173\135j\\O&\20\n\241", 75, 234 }, { "\253޺p", 223, 203 },
  { "2\166#\175<\173E\191T\195", 54, 132 }, { "\170{9\240\181u)\244\177", 153, 189 },
  { "\186\246;\143\228\29~\190\11Q\165", 246, 76 }, { "%\128\228&\132\208\21w\193", 125, 81 },
  { "\157\210\249!\234Ak\158\175\220\247\11<U", 42, 32 }, { "\25\253", 180, 238 },
  { "$\182\1774\28\243\168", 2, 191 }, { "\142\21\149\249\\\239f", 203, 125 },
  { "\210,r\172\192\2318\182\253", 65, 65 }, { "\189F\180\31>\202`\203", 7, 107 },
  { "\195g\240v\176W\8\142\200V\3\168#\171\245", 242, 134 },
  { "1\235\138&v3\250\150\230\174m\t\166", 74, 156 }, { "\0149i\150\184\240\29", 118, 45 },
  { "\0\183X\154c\21\177@\204", 34, 150 }, { "T\184", 147, 89 },
  { "_\172\227\187\26b\148\185\219\195\24?", 235, 44 },
  { "\23Z\195\255d\183\252^\166\244\29e\184", 82, 83 }, { "1%\250\237\209", 224, 233 },
  { "\235T\167\155\22z\200\tGK\201*o\192\0@", 91, 72 }, { "\152B̓\27\183", 145, 159 },
  { "K3\19ڶ\140Z!\1ɞ", 40, 211 }, { "\197\220\236\198\245/<M[", 114, 13 },
  { "\241Ș", 190, 205 }, { "0/\249\191;8\22\239\183sT\22", 36, 203 },
  { "E\232\166S\244\186a", 35, 176 }, { "a\170\199\254", 250, 36 },
  { "\157\248'pR\187\0145w", 36, 54 }, { "\0\137\6\157", 25, 132 },
  { '\158)\136\1\19\166$\152\254R\190"', 245, 102 }, { "#ǁ-\199y#", 10, 172 },
  { "x\217.\157\228N\176\0", 185, 92 }, { "AM-'\186\211\201Û", 23, 231 },
  { "\5ύe\21\237\161y/", 221, 197 }, { "\28ەF\226\156", 28, 173 },
  { "\1\168A\218h\1", 27, 148 }, { "\19Er\150\165Ҡ\232/P", 160, 32 },
  {
    "k\224I\174\26J\168\17\178\21\138\235b\1343\153\245h\212Fe\3x\223\n\186\222E\230I\190\31\150\187",
    154, 105,
  },
  {
    "\132\184\154\151\139jgX\4\21*\7\1\238ؤȴ\167\153dwYJG\2\246\24\248\171\225\206®\169bF5%",
    101, 240,
  },
  { "n\137\160\169\168\183\191", 18, 9 }, { "\135\247<\143\227\221^\205\8i\182", 233, 78 },
  {
    "!\166\246\175\240\148Ԝ\23\151\20\152\223D\0009\250x\241\129\242z\193&\226\27\237e\230X\217N\163\8\196P",
    73, 125,
  },
  { "\26\17\3\217\204\\sxI@#", 228, 228 },
  { "\206\244\229?!fG\171\207\234\2(\251k|\150\183\234", 85, 30 },
})

if getgenv().c6r6Flick and getgenv().c6r6Flick.Unload then
  pcall(getgenv().c6r6Flick.Unload)
end

if not game:IsLoaded() then
  game.Loaded:Wait()
end

print(v6(1) .. tostring(game.PlaceId))
local getService = game:GetService(v6(2))
local getService2 = game:GetService(v6(3))
local getService3 = game:GetService(v6(4))
local getService4 = game:GetService(v6(5))
local getService5 = game:GetService(v6(6))
game:GetService(v6(7))
local getService6 = game:GetService(v6(8))
local getService7 = game:GetService(v6(9))
local getService8 = game:GetService(v6(10))
local getService9 = game:GetService(v6(11))
local getService10 = game:GetService(v6(12))
local localPlayer = getService.LocalPlayer
local currentCamera = getService5.CurrentCamera
local v7 = v6(13)

local function f2(url)
  local ok, result = pcall(game.HttpGetAsync, game, url)

  if ok and type(result) == v6(14) and #result > 0 then
    return result
  end

  for _, value in ipairs({
    getgenv().syn and getgenv().syn.request, getgenv().fluxus and getgenv().fluxus.request,
    getgenv().http and getgenv().http.request, getgenv().request,
  }) do
    if type(value) == v6(15) then
      local ok2, result2 = pcall(value, { Url = url, Method = v6(16) })

      if ok2 and result2 and result2.Body and #result2.Body > 0 then
        return result2.Body
      end
    end
  end
end

local v8 = f2(v7)

if not v8 then
  return warn(v6(17))
end

local ok3, result3 = pcall(loadstring(v8))

if not ok3 or not result3 then
  return warn(v6(18))
end

local window = result3:CreateWindow({
  Name = v6(19),
  LoadingTitle = v6(20),
  LoadingSubtitle = v6(21),
  ConfigurationSaving = { Enabled = true, FolderName = v6(22), FileName = v6(23) },
  KeySystem = false,
})

local c6r6Flick = {
  conns = {},
  cleanups = {},
  threads = {},
  destroyed = false,
  hooks = {},
}

getgenv().c6r6Flick = c6r6Flick

local v9 = {
  Aim = {
    on = false,
    part = v6(24),
    fov = 120,
    smooth = 0.15,
    pred = 0,
    wall = false,
    team = true,
    sticky = false,
    react = 0,
    mode = v6(25),
    key = v6(26),
    show = true,
    fovColor = Color3.fromRGB(255, 80, 80),
    circle = nil,
    current = nil,
    lastacq = 0,
  },
  Silent = {
    on = false,
    part = v6(24),
    fov = 150,
    wall = false,
    team = true,
    chance = 100,
    show = true,
    fovColor = Color3.fromRGB(80, 255, 80),
    circle = nil,
  },
  Trigger = {
    on = false,
    fov = 80,
    delay = 0.08,
    last = 0,
    smart = true,
    team = true,
    show = true,
    randomDelay = 0,
    fovColor = Color3.fromRGB(80, 80, 255),
    circle = nil,
  },
  Hitbox = {
    on = false,
    head = true,
    body = false,
    size = 6,
    trans = 0.7,
    visual = true,
    originals = {},
  },
  ESP = {
    on = false,
    box = true,
    boxStyle = v6(27),
    name = true,
    health = true,
    healthBar = true,
    dist = true,
    weapon = true,
    tracer = false,
    tracerOrigin = v6(28),
    tracerTarget = v6(24),
    headDot = false,
    skeleton = false,
    fillBox = false,
    chams = false,
    chamsFill = Color3.fromRGB(255, 0, 0),
    chamsOutline = Color3.fromRGB(255, 0, 0),
    chamsTransparency = 0.6,
    chamsMaterial = v6(29),
    boxColor = Color3.fromRGB(255, 80, 80),
    tracerColor = Color3.fromRGB(255, 80, 80),
    nameColor = Color3.fromRGB(255, 255, 255),
    skeletonColor = Color3.fromRGB(255, 255, 255),
    filledColor = Color3.fromRGB(255, 0, 0),
    maxDist = 500,
    objs = {},
  },
  Gun = {
    recoil = false,
    spread = false,
    rapid = false,
    infammo = false,
    fastreload = false,
    auto = false,
    noshake = false,
    nomuzzle = false,
  },
  Move = {
    speed = 16,
    speedOn = false,
    jump = 50,
    jumpOn = false,
    fly = false,
    flySpeed = 50,
    noclip = false,
    bhop = false,
    antiFling = false,
    infJump = false,
    gravity = 196.2,
    gravityOn = false,
    freeze = false,
    bv = nil,
    bg = nil,
  },
  Player = {
    godmode = false,
    invisible = false,
    antiAfk = false,
    antiKick = false,
  },
  World = {
    fullbright = false,
    ambient = false,
    ambientColor = Color3.fromRGB(128, 128, 128),
    brightness = false,
    brightnessValue = 2,
    noFog = false,
    fogEnd = 100000,
    time = false,
    timeValue = 14,
    fov = 70,
    fovOn = false,
    oldFov = 70,
    oldLighting = {},
  },
  Interface = {
    crosshair = false,
    crosshairStyle = v6(30),
    crosshairColor = Color3.fromRGB(0, 255, 0),
    crosshairSize = 8,
    crosshairThickness = 1,
    crosshairGui = nil,
    watermark = false,
    watermarkGui = nil,
    fpsLabel = nil,
    pingLabel = nil,
    lastUpdate = 0,
  },
  Misc = {
    killAll = false,
    hitsound = false,
    hitsoundId = v6(31),
    hitsoundVolume = 1,
    lastHealth = {},
    fpsBoost = false,
    chatSpam = false,
    chatMessage = v6(20),
    chatRate = 2,
    autoRespawn = false,
  },
  Session = { kills = 0, deaths = 0, startTime = os.clock() },
}

local function getConnect(connect)
  c6r6Flick.conns[#c6r6Flick.conns + 1] = connect
  return connect
end

local function f3(p2)
  c6r6Flick.cleanups[#c6r6Flick.cleanups + 1] = p2
end

local function f4()
  while v9.Player.invisible do
    local character = localPlayer.Character

    if character then
      for _, value2 in ipairs(character:GetDescendants()) do
        if value2:IsA(v6(47)) and value2.Name ~= v6(33) then
          value2.LocalTransparencyModifier = 1
        end
      end
    end

    task.wait(0.1)
  end

  local character2 = localPlayer.Character

  if character2 then
    for _, value3 in ipairs(character2:GetDescendants()) do
      if value3:IsA(v6(47)) then
        value3.LocalTransparencyModifier = 0
      end
    end
  end
end

local function f5(key2)
  if c6r6Flick.threads[key2] then
    pcall(task.cancel, c6r6Flick.threads[key2])
    c6r6Flick.threads[key2] = nil
  end
end

local function f6()
  if not c6r6Flick.hooks.silent then
    return
  end

  local rawmetatable = getrawmetatable(game)
  setreadonly(rawmetatable, false)
  rawmetatable.__namecall = c6r6Flick.hooks.silentOld
  setreadonly(rawmetatable, true)

  c6r6Flick.hooks.silent = nil
  c6r6Flick.hooks.silentOld = nil
end

local function f7(head, hum, pred)
  if pred <= 0 then
    return head.Position
  end

  local assemblyLinearVelocity = hum.RootPart and hum.RootPart.AssemblyLinearVelocity
    or Vector3.zero

  return head.Position + assemblyLinearVelocity * pred
end

local function f8(key3, p3)
  if c6r6Flick.threads[key3] then
    return
  end

  c6r6Flick.threads[key3] = task.spawn(p3)
end

local function f9()
  local list = {}

  for _, value4 in ipairs(getService:GetPlayers()) do
    if value4 ~= localPlayer then
      local character3 = value4.Character

      if character3 then
        local findFirstChildOfClass = character3:FindFirstChildOfClass(v6(32))
        local findFirstChild = character3:FindFirstChild(v6(33))

        if findFirstChildOfClass and findFirstChildOfClass.Health > 0 and findFirstChild then
          table.insert(list, {
            plr = value4,
            char = character3,
            hum = findFirstChildOfClass,
            hrp = findFirstChild,
            head = character3:FindFirstChild(v6(24)),
          })
        end
      end
    end
  end

  return list
end

local function f10()
  while v9.Move.noclip do
    local character4 = localPlayer.Character

    if character4 then
      for _, value5 in ipairs(character4:GetDescendants()) do
        if value5:IsA(v6(47)) and value5.CanCollide then
          value5.CanCollide = false
        end
      end
    end

    task.wait(0.1)
  end

  local character5 = localPlayer.Character

  if character5 then
    for _, value6 in ipairs(character5:GetDescendants()) do
      if value6:IsA(v6(47)) then
        value6.CanCollide = true
      end
    end
  end
end

local function getVector(position)
  local screenPoint, onScreen = currentCamera:WorldToViewportPoint(position)

  if not onScreen or screenPoint.Z <= 0 then
    return nil
  end

  return Vector2.new(screenPoint.X, screenPoint.Y)
end

local f11

local function f12()
  local instance, v10 = f11()

  if not instance or not v10 then
    return
  end

  local findFirstChild2 = instance:FindFirstChild(v6(33))

  if not findFirstChild2 then
    return
  end

  v10.PlatformStand = true

  v9.Move.bv = Instance.new(v6(44), findFirstChild2)
  v9.Move.bv.MaxForce = Vector3.new(100000, 100000, 100000)
  v9.Move.bv.Velocity = Vector3.zero
  v9.Move.bg = Instance.new(v6(45), findFirstChild2)
  v9.Move.bg.MaxTorque = Vector3.new(100000, 100000, 100000)
  v9.Move.bg.P = 10000

  f8(v6(46), function()
    while v9.Move.fly do
      local v11, v12 = f11()

      if not v11 or not v12 or not v9.Move.bv or not v9.Move.bg then
        break
      end

      local zero = Vector3.zero

      if getService3:IsKeyDown(Enum.KeyCode.W) then
        zero = zero + currentCamera.CFrame.LookVector
      end

      if getService3:IsKeyDown(Enum.KeyCode.S) then
        zero = zero - currentCamera.CFrame.LookVector
      end

      if getService3:IsKeyDown(Enum.KeyCode.A) then
        zero = zero - currentCamera.CFrame.RightVector
      end

      if getService3:IsKeyDown(Enum.KeyCode.D) then
        zero = zero + currentCamera.CFrame.RightVector
      end

      if getService3:IsKeyDown(Enum.KeyCode.Space) then
        zero = zero + Vector3.yAxis
      end

      if getService3:IsKeyDown(Enum.KeyCode.LeftControl) then
        zero = zero - Vector3.yAxis
      end

      if zero.Magnitude > 0 then
        zero = zero.Unit
      end

      v9.Move.bv.Velocity = zero * v9.Move.flySpeed
      v9.Move.bg.CFrame = currentCamera.CFrame

      getService2.Heartbeat:Wait()
    end
  end)
end

local function f13()
  while v9.Move.bhop do
    local _, v13 = f11()

    if v13 and v13:GetState() == Enum.HumanoidStateType.Landed then
      pcall(function() v13:ChangeState(Enum.HumanoidStateType.Jumping) end)
    end

    getService2.RenderStepped:Wait()
  end
end

function f11()
  local character6 = localPlayer.Character

  if not character6 then
    return nil
  end

  local findFirstChildOfClass2 = character6:FindFirstChildOfClass(v6(32))

  if not findFirstChildOfClass2 or findFirstChildOfClass2.Health <= 0 then
    return nil
  end

  return character6, findFirstChildOfClass2
end

local function f14()
  if v9.Move.bv then
    v9.Move.bv:Destroy()
    v9.Move.bv = nil
  end

  if v9.Move.bg then
    v9.Move.bg:Destroy()
    v9.Move.bg = nil
  end

  local _, v14 = f11()

  if v14 then
    v14.PlatformStand = false
  end

  f5(v6(46))
end

local function getFindFirstChild()
  local instance2 = f11()
  return instance2 and instance2:FindFirstChild(v6(33))
end

local f15

local function f16()
  while v9.Trigger.on do
    local now = os.clock()

    local v15 = v9.Trigger.delay
      + (v9.Trigger.randomDelay > 0 and math.random() * v9.Trigger.randomDelay or 0)

    if now - v9.Trigger.last >= v15 then
      local getMouseLocation = getService3:GetMouseLocation()

      local raycastParams = RaycastParams.new()
      raycastParams.FilterType = Enum.RaycastFilterType.Exclude
      raycastParams.FilterDescendantsInstances = { localPlayer.Character }

      local viewportPointToRay = currentCamera:ViewportPointToRay(
        getMouseLocation.X, getMouseLocation.Y
      )

      local raycast = getService5:Raycast(
        viewportPointToRay.Origin, viewportPointToRay.Direction * 2000, raycastParams
      )

      if raycast then
        local findFirstAncestorOfClass = raycast.Instance:FindFirstAncestorOfClass(v6(39))

        if findFirstAncestorOfClass then
          local findFirstChildOfClass3 = findFirstAncestorOfClass:FindFirstChildOfClass(v6(32))
          local getPlayerFromCharacter = getService:GetPlayerFromCharacter(findFirstAncestorOfClass)

          if findFirstChildOfClass3 and findFirstChildOfClass3.Health > 0
            and getPlayerFromCharacter and getPlayerFromCharacter ~= localPlayer then
            if not v9.Trigger.team or getPlayerFromCharacter.Team ~= localPlayer.Team then
              local flag = true

              if v9.Trigger.smart then
                local getState = findFirstChildOfClass3:GetState()

                if getState == Enum.HumanoidStateType.Dead
                  or getState == Enum.HumanoidStateType.FallingDown then
                  flag = false
                end
              end

              if flag then
                local v16 = f15()

                if v16 then
                  v9.Trigger.last = now
                  pcall(function() v16:Activate() end)
                end
              end
            end
          end
        end
      end
    end

    getService2.RenderStepped:Wait()
  end
end

local function getIsDescendantOf(head2)
  local raycastParams2 = RaycastParams.new()
  raycastParams2.FilterType = Enum.RaycastFilterType.Exclude
  raycastParams2.FilterDescendantsInstances = { localPlayer.Character }

  local raycast2 = getService5:Raycast(
    currentCamera.CFrame.Position, head2.Position - currentCamera.CFrame.Position,
    raycastParams2
  )

  return not raycast2 or raycast2.Instance:IsDescendantOf(head2.Parent)
end

function f15()
  local character7 = localPlayer.Character

  if not character7 then
    return nil
  end

  for _, value7 in ipairs(character7:GetChildren()) do
    if value7:IsA(v6(34)) then
      return value7
    end
  end
end

local function f17()
  while v9.Move.gravityOn do
    getService5.Gravity = v9.Move.gravity
    task.wait(0.1)
  end
end

local function f18()
  while v9.Interface.watermark do
    if v9.Interface.watermarkGui then
      local now2 = os.clock()

      if now2 - v9.Interface.lastUpdate > 0.5 then
        v9.Interface.lastUpdate = now2

        local ok4, result4 = pcall(function()
          return math.floor(1 / math.max(getService2.RenderStepped:Wait() + 0.001, 0.001))
        end)

        if ok4 then
          v9.Interface.fpsLabel.Text = v6(63) .. result4
        end

        local getNetworkPing = localPlayer:GetNetworkPing()
        v9.Interface.pingLabel.Text = v6(64) .. math.floor(getNetworkPing * 1000) .. v6(65)
      else
        task.wait(0.5)
      end
    else
      task.wait(0.1)
    end
  end
end

local function f19()
  if c6r6Flick.hooks.antiKick then
    return
  end

  local rawmetatable2 = getrawmetatable(game)
  local namecall = rawmetatable2.__namecall
  setreadonly(rawmetatable2, false)
  c6r6Flick.hooks.antiKickOld = namecall

  rawmetatable2.__namecall = newcclosure(function(p4, ...)
    if getnamecallmethod() == v6(38) and v9.Player.antiKick then
      return nil
    end

    return namecall(p4, ...)
  end)

  setreadonly(rawmetatable2, true)
  c6r6Flick.hooks.antiKick = true
end

local function f20()
  while v9.Player.godmode do
    local _, v17 = f11()

    if v17 then
      pcall(function()
        v17.MaxHealth = math.huge
        v17.Health = math.huge
      end)
    end

    task.wait(0.5)
  end
end

local function f21()
  if v9.Interface.crosshairGui then
    v9.Interface.crosshairGui:Destroy()
    v9.Interface.crosshairGui = nil
  end

  if not v9.Interface.crosshair then
    return
  end

  local instance3 = Instance.new(v6(48))
  instance3.Name = v6(49)
  instance3.IgnoreGuiInset = true
  instance3.ResetOnSpawn = false
  instance3.Parent = getService9

  local function f22(p5, p6, p7, p8)
    local instance4 = Instance.new(v6(50), instance3)
    instance4.Position = UDim2.fromOffset(p5, p6)
    instance4.Size = UDim2.fromOffset(p7, p8)
    instance4.BackgroundColor3 = v9.Interface.crosshairColor
    instance4.BorderSizePixel = 0
  end

  local x = currentCamera.ViewportSize.X
  local v18 = currentCamera.ViewportSize.Y / 2
  local v19 = x / 2
  local crosshairSize = v9.Interface.crosshairSize
  local crosshairThickness = v9.Interface.crosshairThickness

  if v9.Interface.crosshairStyle == v6(30) then
    f22(v19 - crosshairSize, v18 - crosshairThickness / 2, crosshairSize, crosshairThickness)
    f22(v19, v18 - crosshairSize, crosshairThickness, crosshairSize)
    f22(v19 - crosshairSize, v18 + crosshairThickness / 2, crosshairSize, crosshairThickness)
    f22(v19 - crosshairThickness / 2, v18, crosshairThickness, crosshairSize)
  elseif v9.Interface.crosshairStyle == v6(51) then
    f22(v19 - crosshairSize / 2, v18 - crosshairSize / 2, crosshairSize, crosshairSize)
  elseif v9.Interface.crosshairStyle == v6(52) then
    local instance5 = Instance.new(v6(50), instance3)
    instance5.Position = UDim2.fromOffset(v19 - crosshairSize, v18 - crosshairSize)
    instance5.Size = UDim2.fromOffset(crosshairSize * 2, crosshairSize * 2)
    instance5.BackgroundTransparency = 1

    local instance6 = Instance.new(v6(53), instance5)
    instance6.Color = v9.Interface.crosshairColor
    instance6.Thickness = crosshairThickness

    Instance.new(v6(54), instance5).CornerRadius = UDim.new(1, 0)
  end

  v9.Interface.crosshairGui = instance3
end

local function f23(key4)
  local v20 = v9.ESP.objs[key4]

  if not v20 then
    return
  end

  if v20.gui and v20.gui.Parent then
    v20.gui:Destroy()
  end

  if v20.tracer and v20.tracer.Parent then
    v20.tracer:Destroy()
  end

  if v20.hl and v20.hl.Parent then
    v20.hl:Destroy()
  end

  if v20.skeletonFrames then
    for _, value8 in ipairs(v20.skeletonFrames) do
      if value8.Parent then
        value8:Destroy()
      end
    end
  end

  v9.ESP.objs[key4] = nil
end

local function f24()
  while v9.Move.speedOn do
    local _, v21 = f11()

    if v21 then
      v21.WalkSpeed = v9.Move.speed
    end

    task.wait(0.1)
  end
end

local f25

local function f26()
  if c6r6Flick.hooks.silent then
    return
  end

  local rawmetatable3 = getrawmetatable(game)
  local namecall2 = rawmetatable3.__namecall
  setreadonly(rawmetatable3, false)
  c6r6Flick.hooks.silentOld = namecall2

  rawmetatable3.__namecall = newcclosure(function(p9, ...)
    local namecallmethod = getnamecallmethod()

    if (namecallmethod == v6(35) or namecallmethod == v6(36)) and v9.Silent.on then
      if math.random(1, 100) > v9.Silent.chance then
        return namecall2(p9, ...)
      end

      local v22 = f25(v9.Silent.fov, v9.Silent.part, v9.Silent.wall, v9.Silent.team)

      if v22 then
        local head3 = v9.Silent.part == v6(24) and v22.head or v22.hrp

        if head3 then
          local packed = table.pack(...)

          if packed[1] and typeof(packed[1]) == v6(37) then
            local origin = packed[1].Origin
            packed[1] = Ray.new(origin, head3.Position - origin)
          end

          return namecall2(p9, table.unpack(packed, 1, packed.n))
        end
      end
    end

    return namecall2(p9, ...)
  end)

  setreadonly(rawmetatable3, true)
  c6r6Flick.hooks.silent = true
end

function f25(p10, p11, p12, p13)
  local list2 = f9()

  if #list2 == 0 then
    return nil
  end

  local getMouseLocation2 = getService3:GetMouseLocation()
  local v23 = p10
  local v24

  for _, value9 in ipairs(list2) do
    if not (p13 and value9.plr.Team == localPlayer.Team) then
      local head4 = p11 == v6(24) and value9.head or value9.hrp

      if head4 then
        local vector = getVector(head4.Position)

        if vector then
          local magnitude = (vector - getMouseLocation2).Magnitude

          if magnitude < v23 and (not p12 or getIsDescendantOf(head4)) then
            v23 = magnitude
            v24 = value9
          end
        end
      end
    end
  end

  return v24
end

local function f27()
  if not c6r6Flick.hooks.antiKick then
    return
  end

  local rawmetatable4 = getrawmetatable(game)
  setreadonly(rawmetatable4, false)
  rawmetatable4.__namecall = c6r6Flick.hooks.antiKickOld
  setreadonly(rawmetatable4, true)

  c6r6Flick.hooks.antiKick = nil
  c6r6Flick.hooks.antiKickOld = nil
end

local function f28()
  while v9.Move.freeze do
    local character8 = localPlayer.Character

    if character8 then
      for _, value10 in ipairs(character8:GetDescendants()) do
        if value10:IsA(v6(47)) then
          value10.Anchored = true
        end
      end
    end

    task.wait(0.1)
  end

  local character9 = localPlayer.Character

  if character9 then
    for _, value11 in ipairs(character9:GetDescendants()) do
      if value11:IsA(v6(47)) then
        value11.Anchored = false
      end
    end
  end
end

local function f29()
  while v9.Gun.auto do
    if getService3:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
      local v25 = f15()

      if v25 then
        pcall(function() v25:Activate() end)
      end
    end

    task.wait(0.05)
  end
end

local function f30()
  for _, value12 in ipairs(f9()) do
    local list3 = {}

    if v9.Hitbox.head and value12.head then
      table.insert(list3, value12.head)
    end

    if v9.Hitbox.body then
      table.insert(list3, value12.hrp)
    end

    for _, value13 in ipairs(list3) do
      if not v9.Hitbox.originals[value13] then
        v9.Hitbox.originals[value13] = {
          size = value13.Size,
          trans = value13.Transparency,
          collide = value13.CanCollide,
        }
      end

      value13.Size = Vector3.new(v9.Hitbox.size, v9.Hitbox.size, v9.Hitbox.size)

      if v9.Hitbox.visual then
        value13.Transparency = v9.Hitbox.trans
      end

      value13.CanCollide = false
      value13.Massless = true
    end
  end
end

local function f31()
  while v9.Aim.on do
    local now3 = os.clock()

    if now3 - v9.Aim.lastacq >= v9.Aim.react then
      if not v9.Aim.sticky or not v9.Aim.current or v9.Aim.current.hum.Health <= 0 then
        v9.Aim.current = f25(v9.Aim.fov, v9.Aim.part, v9.Aim.wall, v9.Aim.team)
        v9.Aim.lastacq = now3
      end

      local current = v9.Aim.current

      if current and current.hum.Health > 0 then
        local head5 = v9.Aim.part == v6(24) and current.head or current.hrp

        if head5 then
          local cframe = CFrame.lookAt(
            currentCamera.CFrame.Position, f7(head5, current.hum, v9.Aim.pred)
          )

          currentCamera.CFrame = currentCamera.CFrame:Lerp(cframe, v9.Aim.smooth)
        end
      end
    end

    getService2.RenderStepped:Wait()
  end
end

local function f32()
  while v9.Gun.rapid do
    local v26 = f15()

    if v26 then
      pcall(function() v26:Activate() end)
    end

    task.wait(0.05)
  end
end

local function f33()
  for key5, value14 in pairs(v9.Hitbox.originals) do
    if key5 and key5.Parent then
      pcall(function()
        key5.Size = value14.size
        key5.Transparency = value14.trans
        key5.CanCollide = value14.collide
        key5.Massless = false
      end)
    end
  end

  v9.Hitbox.originals = {}
end

local function f34(text)
  local instance7 = Instance.new(v6(66))
  instance7.Name = v6(67)
  instance7.Size = UDim2.fromOffset(220, 100)
  instance7.StudsOffset = Vector3.new(0, 3, 0)
  instance7.AlwaysOnTop = true
  instance7.Adornee = text.hrp
  instance7.Parent = text.char

  local instance8 = Instance.new(v6(50), instance7)
  instance8.Name = v6(68)
  instance8.BackgroundTransparency = 1
  instance8.BorderSizePixel = 0
  instance8.Size = UDim2.fromScale(1, 1)

  local instance9 = Instance.new(v6(53), instance8)
  instance9.Color = v9.ESP.boxColor
  instance9.Thickness = 1

  local instance10 = Instance.new(v6(50), instance8)
  instance10.Name = v6(69)
  instance10.Size = UDim2.fromScale(1, 1)
  instance10.BackgroundColor3 = v9.ESP.filledColor
  instance10.BackgroundTransparency = 0.6
  instance10.BorderSizePixel = 0
  instance10.Visible = false

  local instance11 = Instance.new(v6(70), instance7)
  instance11.Name = v6(71)
  instance11.BackgroundTransparency = 1
  instance11.Size = UDim2.new(1, 0, 0, 14)
  instance11.Position = UDim2.new(0, 0, 0, -16)
  instance11.Font = Enum.Font.GothamBold
  instance11.TextSize = 11
  instance11.TextColor3 = v9.ESP.nameColor
  instance11.TextStrokeTransparency = 0
  instance11.Text = text.plr.Name

  local instance12 = Instance.new(v6(70), instance7)
  instance12.Name = v6(72)
  instance12.BackgroundTransparency = 1
  instance12.Size = UDim2.new(1, 0, 0, 12)
  instance12.Position = UDim2.new(0, 0, 0, 2)
  instance12.Font = Enum.Font.Gotham
  instance12.TextSize = 10
  instance12.TextColor3 = Color3.fromRGB(255, 120, 120)

  local instance13 = Instance.new(v6(50), instance7)
  instance13.Name = v6(73)
  instance13.Size = UDim2.new(0, 4, 1, 0)
  instance13.Position = UDim2.new(0, -6, 0, 0)
  instance13.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
  instance13.BorderSizePixel = 0

  local instance14 = Instance.new(v6(50), instance13)
  instance14.Name = v6(74)
  instance14.Size = UDim2.new(1, 0, 1, 0)
  instance14.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
  instance14.BorderSizePixel = 0

  local instance15 = Instance.new(v6(70), instance7)
  instance15.Name = v6(75)
  instance15.BackgroundTransparency = 1
  instance15.Size = UDim2.new(1, 0, 0, 12)
  instance15.Position = UDim2.new(0, 0, 0, 16)
  instance15.Font = Enum.Font.Gotham
  instance15.TextSize = 10
  instance15.TextColor3 = Color3.fromRGB(200, 200, 200)

  local instance16 = Instance.new(v6(70), instance7)
  instance16.Name = v6(76)
  instance16.BackgroundTransparency = 1
  instance16.Size = UDim2.new(1, 0, 0, 12)
  instance16.Position = UDim2.new(0, 0, 0, 30)
  instance16.Font = Enum.Font.Gotham
  instance16.TextSize = 10
  instance16.TextColor3 = Color3.fromRGB(200, 200, 255)

  local instance17 = Instance.new(v6(50), instance7)
  instance17.Name = v6(77)
  instance17.Size = UDim2.fromOffset(6, 6)
  instance17.AnchorPoint = Vector2.new(0.5, 0.5)
  instance17.Position = UDim2.new(0.5, 0, 0, 0)
  instance17.BackgroundColor3 = v9.ESP.boxColor
  instance17.BorderSizePixel = 0
  instance17.Visible = false

  local corners = {}

  for _, value15 in ipairs({ v6(78), v6(79), v6(80), v6(81) }) do
    local instance18 = Instance.new(v6(50), instance7)
    instance18.Name = value15
    instance18.Size = UDim2.new(0.3, 0, 0, 2)
    instance18.BackgroundColor3 = v9.ESP.boxColor
    instance18.BorderSizePixel = 0

    if value15 == v6(78) then
      instance18.Position = UDim2.new(0, 0, 0, 0)
    elseif value15 == v6(79) then
      instance18.Position = UDim2.new(0.7, 0, 0, 0)
    elseif value15 == v6(80) then
      instance18.Position = UDim2.new(0, 0, 1, -2)
    else
      instance18.Position = UDim2.new(0.7, 0, 1, -2)
    end

    instance18.Visible = false
    table.insert(corners, instance18)
  end

  local instance19 = Instance.new(v6(50))
  instance19.Name = v6(82) .. text.plr.Name
  instance19.AnchorPoint = Vector2.new(0.5, 0.5)
  instance19.BorderSizePixel = 0
  instance19.BackgroundColor3 = v9.ESP.tracerColor
  instance19.Parent = getService9
  instance19.Visible = false

  local instance20

  if v9.ESP.chams then
    instance20 = Instance.new(v6(83), text.char)
    instance20.FillColor = v9.ESP.chamsFill
    instance20.FillTransparency = v9.ESP.chamsTransparency
    instance20.OutlineColor = v9.ESP.chamsOutline
    instance20.OutlineTransparency = 0

    instance20.DepthMode = v9.ESP.chamsMaterial == v6(29)
        and Enum.HighlightDepthMode.AlwaysOnTop
      or Enum.HighlightDepthMode.Occluded
  end

  local skeletonFrames = {}

  if v9.ESP.skeleton then
    for j = 1, 15 do
      local instance21 = Instance.new(v6(50))
      instance21.AnchorPoint = Vector2.new(0.5, 0.5)
      instance21.BorderSizePixel = 0
      instance21.BackgroundColor3 = v9.ESP.skeletonColor
      instance21.Parent = getService9
      instance21.Visible = false

      table.insert(skeletonFrames, instance21)
    end
  end

  v9.ESP.objs[text.char] = {
    gui = instance7,
    tracer = instance19,
    hl = instance20,
    corners = corners,
    skeletonFrames = skeletonFrames,
    head = text.head,
    hrp = text.hrp,
    plr = text.plr,
    last = os.clock(),
  }
end

local function f35()
  while v9.Move.antiFling do
    local findFirstChild3 = getFindFirstChild()

    if findFirstChild3 and findFirstChild3.AssemblyLinearVelocity.Magnitude > 200 then
      findFirstChild3.AssemblyLinearVelocity = Vector3.zero
    end

    task.wait(0.1)
  end
end

local function f36()
  while v9.Move.infJump do
    if getService3:IsKeyDown(Enum.KeyCode.Space) then
      local _, v27 = f11()

      if v27 then
        v27:ChangeState(Enum.HumanoidStateType.Jumping)
      end
    end

    getService2.RenderStepped:Wait()
  end
end

local function f37()
  while v9.Move.jumpOn do
    local _, v28 = f11()

    if v28 then
      v28.JumpPower = v9.Move.jump
    end

    task.wait(0.1)
  end
end

local function f38()
  if v9.World.fullbright then
    v9.World.oldLighting.Ambient = getService6.Ambient
    v9.World.oldLighting.OutdoorAmbient = getService6.OutdoorAmbient
    v9.World.oldLighting.Brightness = getService6.Brightness
    v9.World.oldLighting.ClockTime = getService6.ClockTime
    v9.World.oldLighting.FogEnd = getService6.FogEnd

    getService6.Ambient = Color3.new(1, 1, 1)
    getService6.OutdoorAmbient = Color3.new(1, 1, 1)
    getService6.Brightness = 3
    getService6.ClockTime = 14
    getService6.FogEnd = 1000000
  else
    for key6, value16 in pairs(v9.World.oldLighting) do
      pcall(function() getService6[key6] = value16 end)
    end

    v9.World.oldLighting = {}
  end

  if v9.World.ambient then
    getService6.Ambient = v9.World.ambientColor
  end

  if v9.World.brightness then
    getService6.Brightness = v9.World.brightnessValue
  end

  if v9.World.noFog then
    getService6.FogEnd = v9.World.fogEnd
  end

  if v9.World.time then
    getService6.ClockTime = v9.World.timeValue
  end

  if v9.World.fovOn then
    v9.World.oldFov = currentCamera.FieldOfView
    currentCamera.FieldOfView = v9.World.fov
  else
    currentCamera.FieldOfView = v9.World.oldFov or 70
  end
end

local function f39()
  while v9.Misc.autoRespawn do
    local character10 = localPlayer.Character

    if not character10 or not character10:FindFirstChildOfClass(v6(32))
      or character10:FindFirstChildOfClass(v6(32)).Health <= 0 then
      pcall(function() localPlayer:LoadCharacter() end)
    end

    task.wait(1)
  end
end

local function f40()
  while v9.Misc.hitsound do
    for _, value17 in ipairs(f9()) do
      local v29 = v9.Misc.lastHealth[value17.char]

      if v29 and v29 > value17.hum.Health then
        local instance22 = Instance.new(v6(55), getService9)
        instance22.SoundId = v9.Misc.hitsoundId
        instance22.Volume = v9.Misc.hitsoundVolume
        instance22.PlayOnRemove = true
        instance22:Destroy()
      end

      v9.Misc.lastHealth[value17.char] = value17.hum.Health
    end

    task.wait(0.05)
  end

  v9.Misc.lastHealth = {}
end

local function f41()
  while v9.Misc.fpsBoost do
    pcall(function()
      for _, value18 in ipairs(getService5:GetDescendants()) do
        if value18:IsA(v6(40)) or value18:IsA(v6(56)) or value18:IsA(v6(57))
          or value18:IsA(v6(58)) or value18:IsA(v6(59)) then
          value18.Enabled = false
        end
      end
    end)

    task.wait(2)
  end
end

local function f42()
  while v9.Player.antiAfk do
    local instance23 = Instance.new(v6(12))
    instance23.Parent = getService10

    pcall(function()
      instance23:CaptureController()
      instance23:ClickButton2(Vector2.zero)
    end)

    task.wait(60)
  end
end

local f43

local function f44()
  while v9.Misc.killAll do
    f43()
    task.wait(0.3)
  end
end

function f43()
  for _, _ in ipairs(f9()) do
    local v30 = f15()

    if v30 then
      pcall(function() v30:Activate() end)
    end

    task.wait(0.1)
  end
end

local function f45()
  while v9.Misc.chatSpam do
    pcall(function()
      local findFirstChild4 = getService4:FindFirstChild(v6(60))

      if findFirstChild4 then
        local findFirstChild5 = findFirstChild4:FindFirstChild(v6(61))

        if findFirstChild5 then
          findFirstChild5:FireServer(v9.Misc.chatMessage, v6(62))
        end
      end
    end)

    task.wait(v9.Misc.chatRate)
  end
end

local function f46(p14, p15)
  if not p14.skeletonFrames or #p14.skeletonFrames == 0 then
    return
  end

  local list4

  if p15.char:FindFirstChild(v6(84)) then
    list4 = {
      { v6(24), v6(84) }, { v6(84), v6(85) }, { v6(85), v6(86) }, { v6(86), v6(87) },
      { v6(87), v6(88) }, { v6(85), v6(89) }, { v6(89), v6(90) }, { v6(90), v6(91) },
      { v6(84), v6(92) }, { v6(92), v6(93) }, { v6(93), v6(94) }, { v6(84), v6(95) },
      { v6(95), v6(96) }, { v6(96), v6(97) },
    }
  else
    list4 = {
      { v6(24), v6(98) }, { v6(98), v6(99) }, { v6(98), v6(100) }, { v6(98), v6(101) },
      { v6(98), v6(102) },
    }
  end

  local v31 = 1

  for _, value19 in ipairs(list4) do
    if v31 > #p14.skeletonFrames then
      break
    end

    local findFirstChild6 = p15.char:FindFirstChild(value19[1])
    local char2 = p15.char
    local isA = findFirstChild6
    local findFirstChild7 = char2:FindFirstChild(value19[2])

    if findFirstChild6 then
      isA = findFirstChild7 and findFirstChild6:IsA(v6(47)) and findFirstChild7:IsA(v6(47))
    end

    if isA then
      local vector2 = getVector(findFirstChild6.Position)
      local vector3 = getVector(findFirstChild7.Position)

      if vector2 and vector3 then
        local v32 = p14.skeletonFrames[v31]
        local v33 = vector3 - vector2

        v32.Position = UDim2.fromOffset(
          (vector2.X + vector3.X) / 2, (vector2.Y + vector3.Y) / 2
        )

        v32.Size = UDim2.fromOffset(v33.Magnitude, 1)
        v32.Rotation = math.deg(math.atan2(v33.Y, v33.X))
        v32.BackgroundColor3 = v9.ESP.skeletonColor
        v32.Visible = true

        v31 = v31 + 1
      end
    end
  end

  for k = v31, #p14.skeletonFrames do
    p14.skeletonFrames[k].Visible = false
  end
end

local function f47()
  local vector4

  while v9.ESP.on do
    local v34 = {}

    for _, value20 in ipairs(f9()) do
      v34[value20.char] = true
      local magnitude2 = (value20.hrp.Position - currentCamera.CFrame.Position).Magnitude

      if magnitude2 > v9.ESP.maxDist then
        if v9.ESP.objs[value20.char] then
          v9.ESP.objs[value20.char].gui.Enabled = false
        end
      else
        if not v9.ESP.objs[value20.char] then
          f34(value20)
        end

-- https://leakd.fr
        local v35 = v9.ESP.objs[value20.char]

        if v35 and v35.gui and v35.gui.Parent then
          v35.gui.Enabled = true
          v35.gui.Adornee = value20.hrp

          for _, value21 in ipairs(v35.gui:GetChildren()) do
            if value21.Name == v6(75) then
              value21.Text = math.floor(magnitude2) .. v6(103)
              value21.Visible = v9.ESP.dist
            elseif value21.Name == v6(72) then
              value21.Text = v6(104) .. math.floor(value20.hum.Health)
              value21.Visible = v9.ESP.health
            elseif value21.Name == v6(71) then
              value21.Visible = v9.ESP.name
              value21.TextColor3 = v9.ESP.nameColor
            elseif value21.Name == v6(68) then
              value21.Visible = v9.ESP.box and v9.ESP.boxStyle == v6(27)

              for _, value22 in ipairs(value21:GetChildren()) do
                if value22.Name == v6(69) then
                  value22.Visible = v9.ESP.fillBox
                  value22.BackgroundColor3 = v9.ESP.filledColor
                end

                if value22:IsA(v6(53)) then
                  value22.Color = v9.ESP.boxColor
                end
              end
            elseif value21.Name == v6(77) then
              value21.Visible = v9.ESP.headDot
              value21.BackgroundColor3 = v9.ESP.boxColor
            elseif value21.Name == v6(76) then
              local findFirstChildOfClass4 = value20.char:FindFirstChildOfClass(v6(34))

              if findFirstChildOfClass4 then
                value21.Text = findFirstChildOfClass4.Name
                value21.Visible = v9.ESP.weapon
              else
                value21.Visible = false
              end
            elseif value21.Name == v6(73) then
              value21.Visible = v9.ESP.healthBar
              local findFirstChild8 = value21:FindFirstChild(v6(74))

              if findFirstChild8 then
                local clamped = math.clamp(value20.hum.Health / value20.hum.MaxHealth, 0, 1)
                findFirstChild8.Size = UDim2.new(1, 0, clamped, 0)
                findFirstChild8.Position = UDim2.new(0, 0, 1 - clamped, 0)
              end
            elseif value21.Name == v6(78) or value21.Name == v6(79)
              or value21.Name == v6(80) or value21.Name == v6(81) then
              value21.Visible = v9.ESP.box and v9.ESP.boxStyle == v6(105)
              value21.BackgroundColor3 = v9.ESP.boxColor
            end
          end

          if v35.tracer and v35.tracer.Parent then
            local vector5 = getVector(value20.hrp.Position)

            if vector5 and v9.ESP.tracer then
              if v9.ESP.tracerOrigin == v6(28) then
                vector4 = Vector2.new(
                  currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y
                )
              elseif v9.ESP.tracerOrigin == v6(106) then
                vector4 = Vector2.new(
                  currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y / 2
                )
              else
                vector4 = Vector2.new(currentCamera.ViewportSize.X / 2, 0)
              end

              local v36 = vector5

              if v9.ESP.tracerTarget == v6(24) and value20.head then
                local vector6 = getVector(value20.head.Position)

                if vector6 then
                  v36 = vector6
                end
              end

              local v37 = v36 - vector4

              v35.tracer.Position = UDim2.fromOffset(
                (vector4.X + v36.X) / 2, (vector4.Y + v36.Y) / 2
              )

              v35.tracer.Size = UDim2.fromOffset(v37.Magnitude, 1)
              v35.tracer.Rotation = math.deg(math.atan2(v37.Y, v37.X))
              v35.tracer.BackgroundColor3 = v9.ESP.tracerColor
              v35.tracer.Visible = true
            else
              v35.tracer.Visible = false
            end
          end

          if v9.ESP.skeleton then
            f46(v35, value20)
          end
        end
      end
    end

    for key7, _ in pairs(v9.ESP.objs) do
      if not v34[key7] then
        f23(key7)
      end
    end

    task.wait(0.05)
  end

  for key8, _ in pairs(v9.ESP.objs) do
    f23(key8)
  end
end

f3(function()
  for key9, _ in pairs(v9.ESP.objs) do
    f23(key9)
  end
end)

local drawing = getgenv().Drawing

local function f48(fovColor)
  if not drawing then
    return nil
  end

  local v38 = drawing.new(v6(52))
  v38.Thickness = 1
  v38.Color = fovColor
  v38.Filled = false
  v38.Visible = false

  return v38
end

v9.Aim.circle = f48(v9.Aim.fovColor)
v9.Silent.circle = f48(v9.Silent.fovColor)
v9.Trigger.circle = f48(v9.Trigger.fovColor)

f8(v6(107), function()
  while not c6r6Flick.destroyed do
    local getMouseLocation3 = getService3:GetMouseLocation()

    if v9.Aim.circle then
      v9.Aim.circle.Visible = v9.Aim.on and v9.Aim.show
      v9.Aim.circle.Radius = v9.Aim.fov
      v9.Aim.circle.Position = getMouseLocation3
      v9.Aim.circle.Color = v9.Aim.fovColor
    end

    if v9.Silent.circle then
      v9.Silent.circle.Visible = v9.Silent.on and v9.Silent.show
      v9.Silent.circle.Radius = v9.Silent.fov
      v9.Silent.circle.Position = getMouseLocation3
      v9.Silent.circle.Color = v9.Silent.fovColor
    end

    if v9.Trigger.circle then
      v9.Trigger.circle.Visible = v9.Trigger.on and v9.Trigger.show
      v9.Trigger.circle.Radius = v9.Trigger.fov
      v9.Trigger.circle.Position = getMouseLocation3
      v9.Trigger.circle.Color = v9.Trigger.fovColor
    end

    getService2.RenderStepped:Wait()
  end
end)

f3(function()
  if v9.Aim.circle then
    v9.Aim.circle:Remove()
  end

  if v9.Silent.circle then
    v9.Silent.circle:Remove()
  end

  if v9.Trigger.circle then
    v9.Trigger.circle:Remove()
  end
end)

f8(v6(108), function()
  while not c6r6Flick.destroyed do
    local character11 = localPlayer.Character

    if character11 then
      for _, value23 in ipairs(character11:GetChildren()) do
        if value23:IsA(v6(34)) then
          if v9.Gun.spread then
            pcall(function() value23.Spread = 0 end)
          end

          if v9.Gun.recoil then
            pcall(function() value23.Recoil = 0 end)
          end

          if v9.Gun.noshake then
            pcall(function() value23.ScreenShake = 0 end)
          end

          if v9.Gun.nomuzzle then
            local findFirstChildOfClass5 = value23:FindFirstChildOfClass(v6(40))

            if findFirstChildOfClass5 then
              pcall(function() findFirstChildOfClass5.Enabled = false end)
            end
          end

          if v9.Gun.fastreload then
            local findFirstChild9 = value23:FindFirstChild(v6(41))

            if findFirstChild9 and findFirstChild9:IsA(v6(42)) then
              pcall(function() findFirstChild9.Value = 0.1 end)
            end
          end

          if v9.Gun.infammo then
            local findFirstChild10 = value23:FindFirstChild(v6(43))

            if findFirstChild10 and findFirstChild10:IsA(v6(42)) then
              pcall(function() findFirstChild10.Value = 999 end)
            end
          end
        end
      end
    end

    task.wait(0.15)
  end
end)

getConnect(getService3.InputBegan:Connect(function(input, p16)
  if p16 then
    return
  end

  if v9.Aim.mode == v6(109) and input.KeyCode == Enum.KeyCode[v9.Aim.key] then
    if not v9.Aim.on then
      v9.Aim.on = true
      f8(v6(110), f31)
    end
  end
end))

getConnect(getService3.InputEnded:Connect(function(input2)
  if v9.Aim.mode == v6(109) and input2.KeyCode == Enum.KeyCode[v9.Aim.key] then
    v9.Aim.on = false
    v9.Aim.current = nil
    f5(v6(110))
  end
end))

getConnect(localPlayer.Died:Connect(function()
  local session = v9.Session
  session.deaths = session.deaths + 1
end))

local tab = window:CreateTab(v6(111), nil)
local tab2 = window:CreateTab(v6(112), nil)
local tab3 = window:CreateTab(v6(113), nil)
local tab4 = window:CreateTab(v6(114), nil)
local tab5 = window:CreateTab(v6(115), nil)
local tab6 = window:CreateTab(v6(116), nil)
local tab7 = window:CreateTab(v6(117), nil)

tab:CreateSection(v6(118))

tab:CreateToggle({
  Name = v6(119),
  CurrentValue = false,
  Flag = v6(120),
  Callback = function(value24)
    v9.Aim.on = value24

    if value24 then
      f8(v6(110), f31)
    else
      f5(v6(110))
      v9.Aim.current = nil
    end
  end,
})

tab:CreateSlider({
  Name = v6(121),
  Range = { 20, 800 },
  Increment = 5,
  Suffix = v6(122),
  CurrentValue = 120,
  Flag = v6(123),
  Callback = function(value25) v9.Aim.fov = value25 end,
})

tab:CreateSlider({
  Name = v6(124),
  Range = { 0.01, 1 },
  Increment = 0.01,
  CurrentValue = 0.15,
  Flag = v6(125),
  Callback = function(value26) v9.Aim.smooth = value26 end,
})

tab:CreateDropdown({
  Name = v6(126),
  Options = { v6(24), v6(33) },
  CurrentOption = { v6(24) },
  Flag = v6(127),
  Callback = function(value27) v9.Aim.part = value27[1] end,
})

tab:CreateToggle({
  Name = v6(128),
  CurrentValue = false,
  Flag = v6(129),
  Callback = function(value28) v9.Aim.wall = value28 end,
})

tab:CreateToggle({
  Name = v6(130),
  CurrentValue = true,
  Flag = v6(131),
  Callback = function(value29) v9.Aim.team = value29 end,
})

tab:CreateToggle({
  Name = v6(132),
  CurrentValue = false,
  Flag = v6(133),
  Callback = function(value30) v9.Aim.sticky = value30 end,
})

tab:CreateToggle({
  Name = v6(134),
  CurrentValue = true,
  Flag = v6(135),
  Callback = function(value31) v9.Aim.show = value31 end,
})

tab:CreateColorPicker({
  Name = v6(136),
  Color = Color3.fromRGB(255, 80, 80),
  Flag = v6(137),
  Callback = function(value32) v9.Aim.fovColor = value32 end,
})

tab:CreateSlider({
  Name = v6(138),
  Range = { 0, 0.5 },
  Increment = 0.01,
  CurrentValue = 0,
  Flag = v6(139),
  Callback = function(value33) v9.Aim.pred = value33 end,
})

tab:CreateSlider({
  Name = v6(140),
  Range = { 0, 0.5 },
  Increment = 0.01,
  CurrentValue = 0,
  Flag = v6(141),
  Callback = function(value34) v9.Aim.react = value34 end,
})

tab:CreateDropdown({
  Name = v6(142),
  Options = { v6(109), v6(25) },
  CurrentOption = { v6(25) },
  Flag = v6(143),
  Callback = function(value35) v9.Aim.mode = value35[1] end,
})

tab:CreateKeybind({
  Name = v6(144),
  CurrentKeybind = v6(26),
  HoldToInteract = true,
  Flag = v6(145),
  Callback = function(value36) v9.Aim.key = value36 end,
})

tab:CreateSection(v6(146))

tab:CreateToggle({
  Name = v6(147),
  CurrentValue = false,
  Flag = v6(148),
  Callback = function(value37)
    v9.Silent.on = value37

    if value37 then
      f26()
    else
      f6()
    end
  end,
})

tab:CreateSlider({
  Name = v6(149),
  Range = { 20, 800 },
  Increment = 5,
  Suffix = v6(122),
  CurrentValue = 150,
  Flag = v6(150),
  Callback = function(value38) v9.Silent.fov = value38 end,
})

tab:CreateDropdown({
  Name = v6(151),
  Options = { v6(24), v6(33) },
  CurrentOption = { v6(24) },
  Flag = v6(152),
  Callback = function(value39) v9.Silent.part = value39[1] end,
})

tab:CreateToggle({
  Name = v6(153),
  CurrentValue = false,
  Flag = v6(154),
  Callback = function(value40) v9.Silent.wall = value40 end,
})

tab:CreateToggle({
  Name = v6(155),
  CurrentValue = true,
  Flag = v6(156),
  Callback = function(value41) v9.Silent.team = value41 end,
})

tab:CreateSlider({
  Name = v6(157),
  Range = { 1, 100 },
  Increment = 1,
  Suffix = v6(158),
  CurrentValue = 100,
  Flag = v6(159),
  Callback = function(value42) v9.Silent.chance = value42 end,
})

tab:CreateToggle({
  Name = v6(160),
  CurrentValue = true,
  Flag = v6(161),
  Callback = function(value43) v9.Silent.show = value43 end,
})

tab:CreateColorPicker({
  Name = v6(162),
  Color = Color3.fromRGB(80, 255, 80),
  Flag = v6(163),
  Callback = function(value44) v9.Silent.fovColor = value44 end,
})

tab:CreateSection(v6(164))

tab:CreateToggle({
  Name = v6(165),
  CurrentValue = false,
  Flag = v6(166),
  Callback = function(value45)
    v9.Trigger.on = value45

    if value45 then
      f8(v6(167), f16)
    else
      f5(v6(167))
    end
  end,
})

tab:CreateSlider({
  Name = v6(168),
  Range = { 10, 400 },
  Increment = 5,
  Suffix = v6(122),
  CurrentValue = 80,
  Flag = v6(169),
  Callback = function(value46) v9.Trigger.fov = value46 end,
})

tab:CreateSlider({
  Name = v6(170),
  Range = { 0.01, 0.5 },
  Increment = 0.01,
  CurrentValue = 0.08,
  Flag = v6(171),
  Callback = function(value47) v9.Trigger.delay = value47 end,
})

tab:CreateSlider({
  Name = v6(172),
  Range = { 0, 0.3 },
  Increment = 0.01,
  CurrentValue = 0,
  Flag = v6(173),
  Callback = function(value48) v9.Trigger.randomDelay = value48 end,
})

tab:CreateToggle({
  Name = v6(174),
  CurrentValue = true,
  Flag = v6(175),
  Callback = function(value49) v9.Trigger.smart = value49 end,
})

tab:CreateToggle({
  Name = v6(176),
  CurrentValue = true,
  Flag = v6(177),
  Callback = function(value50) v9.Trigger.team = value50 end,
})

tab:CreateSection(v6(178))

tab:CreateToggle({
  Name = v6(179),
  CurrentValue = false,
  Flag = v6(180),
  Callback = function(value51)
    v9.Hitbox.on = value51

    if value51 then
      f8(v6(181), function()
        while v9.Hitbox.on do
          f30()
          task.wait(0.1)
        end

        f33()
      end)
    else
      f5(v6(181))
      f33()
    end
  end,
})

tab:CreateToggle({
  Name = v6(182),
  CurrentValue = true,
  Flag = v6(183),
  Callback = function(value52) v9.Hitbox.head = value52 end,
})

tab:CreateToggle({
  Name = v6(184),
  CurrentValue = false,
  Flag = v6(185),
  Callback = function(value53) v9.Hitbox.body = value53 end,
})

tab:CreateSlider({
  Name = v6(186),
  Range = { 2, 30 },
  Increment = 1,
  CurrentValue = 6,
  Flag = v6(187),
  Callback = function(value54) v9.Hitbox.size = value54 end,
})

tab:CreateSlider({
  Name = v6(188),
  Range = { 0, 1 },
  Increment = 0.05,
  CurrentValue = 0.7,
  Flag = v6(189),
  Callback = function(value55) v9.Hitbox.trans = value55 end,
})

tab:CreateToggle({
  Name = v6(190),
  CurrentValue = true,
  Flag = v6(191),
  Callback = function(value56) v9.Hitbox.visual = value56 end,
})

tab:CreateSection(v6(192))

tab:CreateToggle({
  Name = v6(193),
  CurrentValue = false,
  Flag = v6(194),
  Callback = function(value57) v9.Gun.recoil = value57 end,
})

tab:CreateToggle({
  Name = v6(195),
  CurrentValue = false,
  Flag = v6(196),
  Callback = function(value58) v9.Gun.spread = value58 end,
})

tab:CreateToggle({
  Name = v6(197),
  CurrentValue = false,
  Flag = v6(198),
  Callback = function(value59) v9.Gun.noshake = value59 end,
})

tab:CreateToggle({
  Name = v6(199),
  CurrentValue = false,
  Flag = v6(200),
  Callback = function(value60) v9.Gun.nomuzzle = value60 end,
})

tab:CreateToggle({
  Name = v6(201),
  CurrentValue = false,
  Flag = v6(202),
  Callback = function(value61)
    v9.Gun.rapid = value61

    if value61 then
      f8(v6(203), f32)
    else
      f5(v6(203))
    end
  end,
})

tab:CreateToggle({
  Name = v6(204),
  CurrentValue = false,
  Flag = v6(205),
  Callback = function(value62) v9.Gun.infammo = value62 end,
})

tab:CreateToggle({
  Name = v6(206),
  CurrentValue = false,
  Flag = v6(207),
  Callback = function(value63) v9.Gun.fastreload = value63 end,
})

tab:CreateToggle({
  Name = v6(208),
  CurrentValue = false,
  Flag = v6(209),
  Callback = function(value64)
    v9.Gun.auto = value64

    if value64 then
      f8(v6(210), f29)
    else
      f5(v6(210))
    end
  end,
})

tab2:CreateSection(v6(211))

tab2:CreateToggle({
  Name = v6(212),
  CurrentValue = false,
  Flag = v6(213),
  Callback = function(value65)
    v9.ESP.on = value65

    if value65 then
      f8(v6(214), f47)
    else
      f5(v6(214))
    end
  end,
})

tab2:CreateSlider({
  Name = v6(215),
  Range = { 50, 2000 },
  Increment = 10,
  CurrentValue = 500,
  Flag = v6(216),
  Callback = function(value66) v9.ESP.maxDist = value66 end,
})

tab2:CreateToggle({
  Name = v6(68),
  CurrentValue = true,
  Flag = v6(217),
  Callback = function(value67) v9.ESP.box = value67 end,
})

tab2:CreateDropdown({
  Name = v6(218),
  Options = { v6(27), v6(105) },
  CurrentOption = { v6(27) },
  Flag = v6(219),
  Callback = function(value68) v9.ESP.boxStyle = value68[1] end,
})

tab2:CreateToggle({
  Name = v6(220),
  CurrentValue = false,
  Flag = v6(221),
  Callback = function(value69) v9.ESP.fillBox = value69 end,
})

tab2:CreateColorPicker({
  Name = v6(222),
  Color = Color3.fromRGB(255, 80, 80),
  Flag = v6(223),
  Callback = function(value70) v9.ESP.boxColor = value70 end,
})

tab2:CreateToggle({
  Name = v6(71),
  CurrentValue = true,
  Flag = v6(224),
  Callback = function(value71) v9.ESP.name = value71 end,
})

tab2:CreateColorPicker({
  Name = v6(225),
  Color = Color3.fromRGB(255, 255, 255),
  Flag = v6(226),
  Callback = function(value72) v9.ESP.nameColor = value72 end,
})

tab2:CreateToggle({
  Name = v6(227),
  CurrentValue = true,
  Flag = v6(228),
  Callback = function(value73) v9.ESP.health = value73 end,
})

tab2:CreateToggle({
  Name = v6(229),
  CurrentValue = true,
  Flag = v6(230),
  Callback = function(value74) v9.ESP.healthBar = value74 end,
})

tab2:CreateToggle({
  Name = v6(231),
  CurrentValue = true,
  Flag = v6(232),
  Callback = function(value75) v9.ESP.dist = value75 end,
})

tab2:CreateToggle({
  Name = v6(76),
  CurrentValue = true,
  Flag = v6(233),
  Callback = function(value76) v9.ESP.weapon = value76 end,
})

tab2:CreateToggle({
  Name = v6(234),
  CurrentValue = false,
  Flag = v6(235),
  Callback = function(value77) v9.ESP.tracer = value77 end,
})

tab2:CreateDropdown({
  Name = v6(236),
  Options = { v6(28), v6(106), v6(237) },
  CurrentOption = { v6(28) },
  Flag = v6(238),
  Callback = function(value78) v9.ESP.tracerOrigin = value78[1] end,
})

tab2:CreateDropdown({
  Name = v6(239),
  Options = { v6(24), v6(240) },
  CurrentOption = { v6(24) },
  Flag = v6(241),
  Callback = function(value79) v9.ESP.tracerTarget = value79[1] end,
})

tab2:CreateColorPicker({
  Name = v6(242),
  Color = Color3.fromRGB(255, 80, 80),
  Flag = v6(243),
  Callback = function(value80) v9.ESP.tracerColor = value80 end,
})

tab2:CreateToggle({
  Name = v6(244),
  CurrentValue = false,
  Flag = v6(245),
  Callback = function(value81) v9.ESP.headDot = value81 end,
})

tab2:CreateToggle({
  Name = v6(246),
  CurrentValue = false,
  Flag = v6(247),
  Callback = function(value82)
    v9.ESP.skeleton = value82

    if value82 then
      for _, value83 in pairs(v9.ESP.objs) do
        if not value83.skeletonFrames or #value83.skeletonFrames == 0 then
          local skeletonFrames2 = {}

          for m = 1, 15 do
            local instance24 = Instance.new(v6(50))
            instance24.AnchorPoint = Vector2.new(0.5, 0.5)
            instance24.BorderSizePixel = 0
            instance24.BackgroundColor3 = v9.ESP.skeletonColor
            instance24.Parent = getService9
            instance24.Visible = false

            table.insert(skeletonFrames2, instance24)
          end

          value83.skeletonFrames = skeletonFrames2
        end
      end
    else
      for _, value84 in pairs(v9.ESP.objs) do
        if value84.skeletonFrames then
          for _, value85 in ipairs(value84.skeletonFrames) do
            value85:Destroy()
          end

          value84.skeletonFrames = {}
        end
      end
    end
  end,
})

tab2:CreateColorPicker({
  Name = v6(248),
  Color = Color3.fromRGB(255, 255, 255),
  Flag = v6(249),
  Callback = function(value86) v9.ESP.skeletonColor = value86 end,
})

tab2:CreateSection(v6(250))

tab2:CreateToggle({
  Name = v6(251),
  CurrentValue = false,
  Flag = v6(252),
  Callback = function(value87)
    v9.ESP.chams = value87

    for key10, value88 in pairs(v9.ESP.objs) do
      if value87 and not value88.hl and key10.Parent then
        local instance25 = Instance.new(v6(83), key10)
        instance25.FillColor = v9.ESP.chamsFill
        instance25.FillTransparency = v9.ESP.chamsTransparency
        instance25.OutlineColor = v9.ESP.chamsOutline
        instance25.OutlineTransparency = 0

        instance25.DepthMode = v9.ESP.chamsMaterial == v6(29)
            and Enum.HighlightDepthMode.AlwaysOnTop
          or Enum.HighlightDepthMode.Occluded

        value88.hl = instance25
      elseif not value87 and value88.hl then
        value88.hl:Destroy()
        value88.hl = nil
      end
    end
  end,
})

tab2:CreateColorPicker({
  Name = v6(253),
  Color = Color3.fromRGB(255, 0, 0),
  Flag = v6(254),
  Callback = function(value89)
    v9.ESP.chamsFill = value89

    for _, value90 in pairs(v9.ESP.objs) do
      if value90.hl then
        value90.hl.FillColor = value89
      end
    end
  end,
})

tab2:CreateColorPicker({
  Name = v6(255),
  Color = Color3.fromRGB(255, 0, 0),
  Flag = v6(256),
  Callback = function(value91)
    v9.ESP.chamsOutline = value91

    for _, value92 in pairs(v9.ESP.objs) do
      if value92.hl then
        value92.hl.OutlineColor = value91
      end
    end
  end,
})

tab2:CreateSlider({
  Name = v6(257),
  Range = { 0, 1 },
  Increment = 0.05,
  CurrentValue = 0.6,
  Flag = v6(258),
  Callback = function(value93)
    v9.ESP.chamsTransparency = value93

    for _, value94 in pairs(v9.ESP.objs) do
      if value94.hl then
        value94.hl.FillTransparency = value93
      end
    end
  end,
})

tab3:CreateSection(v6(259))

tab3:CreateToggle({
  Name = v6(260),
  CurrentValue = false,
  Flag = v6(261),
  Callback = function(value95)
    v9.Move.speedOn = value95

    if value95 then
      f8(v6(262), f24)
    else
      f5(v6(262))
    end
  end,
})

tab3:CreateSlider({
  Name = v6(263),
  Range = { 16, 300 },
  Increment = 1,
  CurrentValue = 16,
  Flag = v6(264),
  Callback = function(value96) v9.Move.speed = value96 end,
})

tab3:CreateSection(v6(265))

tab3:CreateToggle({
  Name = v6(266),
  CurrentValue = false,
  Flag = v6(267),
  Callback = function(value97)
    v9.Move.jumpOn = value97

    if value97 then
      f8(v6(268), f37)
    else
      f5(v6(268))
    end
  end,
})

tab3:CreateSlider({
  Name = v6(269),
  Range = { 50, 400 },
  Increment = 5,
  CurrentValue = 50,
  Flag = v6(270),
  Callback = function(value98) v9.Move.jump = value98 end,
})

tab3:CreateToggle({
  Name = v6(271),
  CurrentValue = false,
  Flag = v6(272),
  Callback = function(value99)
    v9.Move.infJump = value99

    if value99 then
      f8(v6(272), f36)
    else
      f5(v6(272))
    end
  end,
})

tab3:CreateSection(v6(273))

tab3:CreateToggle({
  Name = v6(273),
  CurrentValue = false,
  Flag = v6(46),
  Callback = function(value100)
    v9.Move.fly = value100

    if value100 then
      f12()
    else
      f14()
    end
  end,
})

tab3:CreateSlider({
  Name = v6(274),
  Range = { 10, 300 },
  Increment = 5,
  CurrentValue = 50,
  Flag = v6(275),
  Callback = function(value101) v9.Move.flySpeed = value101 end,
})

tab3:CreateSection(v6(276))

tab3:CreateToggle({
  Name = v6(276),
  CurrentValue = false,
  Flag = v6(277),
  Callback = function(value102)
    v9.Move.noclip = value102

    if value102 then
      f8(v6(277), f10)
    else
      f5(v6(277))
    end
  end,
})

tab3:CreateSection(v6(278))

tab3:CreateToggle({
  Name = v6(279),
  CurrentValue = false,
  Flag = v6(280),
  Callback = function(value103)
    v9.Move.bhop = value103

    if value103 then
      f8(v6(280), f13)
    else
      f5(v6(280))
    end
  end,
})

tab3:CreateToggle({
  Name = v6(281),
  CurrentValue = false,
  Flag = v6(282),
  Callback = function(value104)
    v9.Move.antiFling = value104

    if value104 then
      f8(v6(282), f35)
    else
      f5(v6(282))
    end
  end,
})

tab3:CreateSection(v6(283))

tab3:CreateToggle({
  Name = v6(284),
  CurrentValue = false,
  Flag = v6(285),
  Callback = function(value105)
    v9.Move.gravityOn = value105

    if value105 then
      f8(v6(286), f17)
    else
      f5(v6(286))
    end
  end,
})

tab3:CreateSlider({
  Name = v6(283),
  Range = { 0, 500 },
  Increment = 1,
  CurrentValue = 196,
  Flag = v6(287),
  Callback = function(value106) v9.Move.gravity = value106 end,
})

tab3:CreateSection(v6(288))

tab3:CreateToggle({
  Name = v6(289),
  CurrentValue = false,
  Flag = v6(290),
  Callback = function(value107)
    v9.Move.freeze = value107

    if value107 then
      f8(v6(290), f28)
    else
      f5(v6(290))
    end
  end,
})

tab4:CreateSection(v6(8))

tab4:CreateToggle({
  Name = v6(291),
  CurrentValue = false,
  Flag = v6(292),
  Callback = function(value108)
    v9.World.fullbright = value108
    f38()
  end,
})

tab4:CreateToggle({
  Name = v6(293),
  CurrentValue = false,
  Flag = v6(294),
  Callback = function(value109)
    v9.World.ambient = value109
    f38()
  end,
})

tab4:CreateColorPicker({
  Name = v6(295),
  Color = Color3.fromRGB(128, 128, 128),
  Flag = v6(296),
  Callback = function(value110)
    v9.World.ambientColor = value110
    f38()
  end,
})

tab4:CreateToggle({
  Name = v6(297),
  CurrentValue = false,
  Flag = v6(298),
  Callback = function(value111)
    v9.World.brightness = value111
    f38()
  end,
})

tab4:CreateSlider({
  Name = v6(299),
  Range = { 0, 10 },
  Increment = 0.1,
  CurrentValue = 2,
  Flag = v6(300),
  Callback = function(value112)
    v9.World.brightnessValue = value112
    f38()
  end,
})

tab4:CreateToggle({
  Name = v6(301),
  CurrentValue = false,
  Flag = v6(302),
  Callback = function(value113)
    v9.World.noFog = value113
    f38()
  end,
})

tab4:CreateToggle({
  Name = v6(303),
  CurrentValue = false,
  Flag = v6(304),
  Callback = function(value114)
    v9.World.time = value114
    f38()
  end,
})

tab4:CreateSlider({
  Name = v6(305),
  Range = { 0, 24 },
  Increment = 0.5,
  CurrentValue = 14,
  Flag = v6(306),
  Callback = function(value115)
    v9.World.timeValue = value115
    f38()
  end,
})

tab4:CreateSection(v6(307))

tab4:CreateToggle({
  Name = v6(308),
  CurrentValue = false,
  Flag = v6(309),
  Callback = function(value116)
    v9.World.fovOn = value116
    f38()
  end,
})

tab4:CreateSlider({
  Name = v6(310),
  Range = { 30, 120 },
  Increment = 1,
  CurrentValue = 70,
  Flag = v6(311),
  Callback = function(value117)
    v9.World.fov = value117
    f38()
  end,
})

tab5:CreateSection(v6(312))

tab5:CreateToggle({
  Name = v6(313),
  CurrentValue = false,
  Flag = v6(314),
  Callback = function(value118)
    v9.Player.godmode = value118

    if value118 then
      f8(v6(314), f20)
    else
      f5(v6(314))
    end
  end,
})

tab5:CreateSection(v6(315))

tab5:CreateToggle({
  Name = v6(316),
  CurrentValue = false,
  Flag = v6(317),
  Callback = function(value119)
    v9.Player.invisible = value119

    if value119 then
      f8(v6(317), f4)
    else
      f5(v6(317))
    end
  end,
})

tab5:CreateSection(v6(318))

tab5:CreateToggle({
  Name = v6(319),
  CurrentValue = false,
  Flag = v6(320),
  Callback = function(value120)
    v9.Player.antiKick = value120

    if value120 then
      f19()
    else
      f27()
    end
  end,
})

tab5:CreateToggle({
  Name = v6(321),
  CurrentValue = false,
  Flag = v6(322),
  Callback = function(value121)
    v9.Player.antiAfk = value121

    if value121 then
      f8(v6(322), f42)
    else
      f5(v6(322))
    end
  end,
})

tab6:CreateSection(v6(323))

tab6:CreateToggle({
  Name = v6(324),
  CurrentValue = false,
  Flag = v6(325),
  Callback = function(value122)
    v9.Interface.crosshair = value122
    f21()
  end,
})

tab6:CreateDropdown({
  Name = v6(326),
  Options = { v6(30), v6(51), v6(52) },
  CurrentOption = { v6(30) },
  Flag = v6(327),
  Callback = function(value123)
    v9.Interface.crosshairStyle = value123[1]
    f21()
  end,
})

tab6:CreateColorPicker({
  Name = v6(328),
  Color = Color3.fromRGB(0, 255, 0),
  Flag = v6(329),
  Callback = function(value124)
    v9.Interface.crosshairColor = value124
    f21()
  end,
})

tab6:CreateSlider({
  Name = v6(330),
  Range = { 2, 30 },
  Increment = 1,
  CurrentValue = 8,
  Flag = v6(331),
  Callback = function(value125)
    v9.Interface.crosshairSize = value125
    f21()
  end,
})

tab6:CreateSlider({
  Name = v6(332),
  Range = { 1, 5 },
  Increment = 1,
  CurrentValue = 1,
  Flag = v6(333),
  Callback = function(value126)
    v9.Interface.crosshairThickness = value126
    f21()
  end,
})

tab6:CreateSection(v6(334))

tab6:CreateToggle({
  Name = v6(335),
  CurrentValue = false,
  Flag = v6(336),
  Callback = function(value127)
    v9.Interface.watermark = value127

    if value127 then
      if v9.Interface.watermarkGui then
        v9.Interface.watermarkGui:Destroy()
      end

      local instance26 = Instance.new(v6(48))
      instance26.Name = v6(337)
      instance26.IgnoreGuiInset = true
      instance26.ResetOnSpawn = false
      instance26.Parent = getService9

      local instance27 = Instance.new(v6(50), instance26)
      instance27.Size = UDim2.fromOffset(220, 60)
      instance27.Position = UDim2.fromOffset(10, 10)
      instance27.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
      instance27.BackgroundTransparency = 0.3
      instance27.BorderSizePixel = 0

      Instance.new(v6(54), instance27).CornerRadius = UDim.new(0, 6)
      Instance.new(v6(53), instance27).Color = Color3.fromRGB(200, 60, 60)

      local instance28 = Instance.new(v6(70), instance27)
      instance28.Size = UDim2.new(1, 0, 0, 20)
      instance28.BackgroundTransparency = 1
      instance28.Text = v6(19)
      instance28.TextColor3 = Color3.fromRGB(200, 60, 60)
      instance28.Font = Enum.Font.GothamBold
      instance28.TextSize = 12

      local instance29 = Instance.new(v6(70), instance27)
      instance29.Size = UDim2.new(1, 0, 0, 16)
      instance29.Position = UDim2.fromOffset(0, 22)
      instance29.BackgroundTransparency = 1
      instance29.Text = v6(338)
      instance29.TextColor3 = Color3.fromRGB(255, 255, 255)
      instance29.Font = Enum.Font.Gotham
      instance29.TextSize = 10

      local instance30 = Instance.new(v6(70), instance27)
      instance30.Size = UDim2.new(1, 0, 0, 16)
      instance30.Position = UDim2.fromOffset(0, 38)
      instance30.BackgroundTransparency = 1
      instance30.Text = v6(339)
      instance30.TextColor3 = Color3.fromRGB(255, 255, 255)
      instance30.Font = Enum.Font.Gotham
      instance30.TextSize = 10

      v9.Interface.watermarkGui = instance26
      v9.Interface.fpsLabel = instance29
      v9.Interface.pingLabel = instance30

      f8(v6(336), f18)
    else
      if v9.Interface.watermarkGui then
        v9.Interface.watermarkGui:Destroy()
        v9.Interface.watermarkGui = nil
      end

      f5(v6(336))
    end
  end,
})

tab7:CreateSection(v6(340))
tab7:CreateButton({ Name = v6(341), Callback = function() f43() end })

tab7:CreateToggle({
  Name = v6(342),
  CurrentValue = false,
  Flag = v6(343),
  Callback = function(value128)
    v9.Misc.killAll = value128

    if value128 then
      f8(v6(343), f44)
    else
      f5(v6(343))
    end
  end,
})

tab7:CreateSection(v6(55))

tab7:CreateToggle({
  Name = v6(344),
  CurrentValue = false,
  Flag = v6(345),
  Callback = function(value129)
    v9.Misc.hitsound = value129

    if value129 then
      f8(v6(345), f40)
    else
      f5(v6(345))
    end
  end,
})

tab7:CreateInput({
  Name = v6(346),
  CurrentValue = v6(31),
  PlaceholderText = v6(347),
  RemoveTextAfterFocusLost = false,
  Flag = v6(348),
  Callback = function(value130) v9.Misc.hitsoundId = value130 end,
})

tab7:CreateSlider({
  Name = v6(349),
  Range = { 0, 5 },
  Increment = 0.1,
  CurrentValue = 1,
  Flag = v6(350),
  Callback = function(value131) v9.Misc.hitsoundVolume = value131 end,
})

tab7:CreateSection(v6(351))

tab7:CreateToggle({
  Name = v6(352),
  CurrentValue = false,
  Flag = v6(353),
  Callback = function(value132)
    v9.Misc.fpsBoost = value132

    if value132 then
      f8(v6(353), f41)
    else
      f5(v6(353))
    end
  end,
})

tab7:CreateToggle({
  Name = v6(354),
  CurrentValue = false,
  Flag = v6(355),
  Callback = function(value133)
    v9.Misc.autoRespawn = value133

    if value133 then
      f8(v6(355), f39)
    else
      f5(v6(355))
    end
  end,
})

tab7:CreateSection(v6(356))

tab7:CreateToggle({
  Name = v6(357),
  CurrentValue = false,
  Flag = v6(358),
  Callback = function(value134)
    v9.Misc.chatSpam = value134

    if value134 then
      f8(v6(358), f45)
    else
      f5(v6(358))
    end
  end,
})

tab7:CreateInput({
  Name = v6(359),
  CurrentValue = v6(20),
  PlaceholderText = v6(360),
  RemoveTextAfterFocusLost = false,
  Flag = v6(361),
  Callback = function(value135) v9.Misc.chatMessage = value135 end,
})

tab7:CreateSlider({
  Name = v6(362),
  Range = { 0.5, 10 },
  Increment = 0.5,
  CurrentValue = 2,
  Flag = v6(363),
  Callback = function(value136) v9.Misc.chatRate = value136 end,
})

tab7:CreateSection(v6(364))

tab7:CreateButton({
  Name = v6(365),
  Callback = function() getService7:Teleport(game.PlaceId, localPlayer) end,
})

tab7:CreateButton({
  Name = v6(366),
  Callback = function()
    local list5 = {}

    local ok5, result5 = pcall(function()
      return game:HttpGet(v6(367) .. game.PlaceId .. v6(368))
    end)

    if ok5 and result5 then
      local ok6, result6 = pcall(function() return getService8:JSONDecode(result5) end)

      if ok6 and result6 then
        for _, value137 in ipairs(result6.data or {}) do
          if value137.playing < value137.maxPlayers and value137.id ~= game.JobId then
            table.insert(list5, value137.id)
          end
        end
      end
    end

    if #list5 > 0 then
      pcall(function()
        getService7:TeleportToPlaceInstance(
          game.PlaceId, list5[math.random(1, #list5)], localPlayer
        )
      end)
    end
  end,
})

tab7:CreateSection(v6(369))

tab7:CreateButton({
  Name = v6(370),
  Callback = function()
    local rounded = math.floor(os.clock() - v9.Session.startTime)
    print(string.format(v6(371), v9.Session.kills, v9.Session.deaths, rounded))
  end,
})

tab7:CreateButton({
  Name = v6(372),
  Callback = function()
    v9.Session.kills = 0
    v9.Session.deaths = 0
    v9.Session.startTime = os.clock()
  end,
})

function c6r6Flick.Unload()
  if c6r6Flick.destroyed then
    return
  end

  c6r6Flick.destroyed = true

  for key11 in pairs(c6r6Flick.threads) do
    f5(key11)
  end

  for _, _ in ipairs(c6r6Flick.cleanups) do
  end

  for _, value138 in ipairs(c6r6Flick.conns) do
    pcall(function() value138:Disconnect() end)
  end

  pcall(f6)
  pcall(f27)
  pcall(f33)
  pcall(f14)

  pcall(function()
    if v9.Interface.crosshairGui then
      v9.Interface.crosshairGui:Destroy()
    end
  end)

  pcall(function()
    if v9.Interface.watermarkGui then
      v9.Interface.watermarkGui:Destroy()
    end
  end)

  pcall(function()
    for key12, _ in pairs(v9.ESP.objs) do
      f23(key12)
    end
  end)

  pcall(f38)
  pcall(function() window:Destroy() end)

  if getgenv().c6r6Flick == c6r6Flick then
    getgenv().c6r6Flick = nil
  end
end

print(v6(373))
