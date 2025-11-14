#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA008.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA008
Cadastro MVC dos Países do banco central/SISCOMEX

@author Marcio Nunes
@since 03/07/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA008()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Cadastro de País do banco central/SISCOMEX
oBrw:SetAlias( 'C08')
oBrw:SetMenuDef( 'TAFA008' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Marcio Nunes
@since 03/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA008" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Marcio Nunes
@since 03/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC08 	:= 	FWFormStruct( 1, 'C08' )
Local oModel 	:= 	MPFormModel():New( 'TAFA008' )

oModel:AddFields('MODEL_C08', /*cOwner*/, oStruC08)

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Marcio Nunes
@since 03/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA008' )
Local 	oStruC08 	:= 	FWFormStruct( 2, 'C08' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C08', oStruC08, 'MODEL_C08' )

oView:EnableTitleView( 'VIEW_C08', STR0001 ) //Cadastro de País do banco central/SISCOMEX
oView:CreateHorizontalBox( 'FIELDSC08', 100 )
oView:SetOwnerView( 'VIEW_C08', 'FIELDSC08' )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuCont

Rotina para carga e atualização da tabela autocontida.

@Param		nVerEmp	-	Versão corrente na empresa
			nVerAtu	-	Versão atual ( passado como referência )

@Return	aRet		-	Array com estrutura de campos e conteúdo da tabela

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function FAtuCont( nVerEmp, nVerAtu )

Local aHeader	:=	{}
Local aBody	:=	{}
Local aRet		:=	{}

nVerAtu := 1012.01

If nVerEmp < nVerAtu
	aAdd( aHeader, "C08_FILIAL" )
	aAdd( aHeader, "C08_ID" )
	aAdd( aHeader, "C08_CODIGO" )
	aAdd( aHeader, "C08_DESCRI" )
	aAdd( aHeader, "C08_PAISSX" )
	aAdd( aHeader, "C08_JURIDI" )

	aAdd( aBody, { "", "000001", "01058", "BRASIL", "105", "BR" } )
	aAdd( aBody, { "", "000002", "00132", "AFEGANISTAO", "013","AF" } )
	aAdd( aBody, { "", "000003", "00175", "ALBANIA, REPUBLICA DA", "017", "AL" } )
	aAdd( aBody, { "", "000004", "00230", "ALEMANHA", "023","DE" } )
	aAdd( aBody, { "", "000005", "00310", "BURKINA FASO", "031","BF" } )
	aAdd( aBody, { "", "000006", "00370", "ANDORRA", "037", "AD" } )
	aAdd( aBody, { "", "000007", "00400", "ANGOLA", "040","AO" } )
	aAdd( aBody, { "", "000008", "00418", "ANGUILLA", "041", "AI" } )
	aAdd( aBody, { "", "000009", "00434", "ANTIGUA E BARBUDA", "043", "AG" } )
	aAdd( aBody, { "", "000010", "00477", "ANTILHAS HOLANDESAS", "047", "AN" } )
	aAdd( aBody, { "", "000011", "00531", "ARABIA SAUDITA", "053", "SA" } )
	aAdd( aBody, { "", "000012", "00590", "ARGELIA", "059", "DZ" } )
	aAdd( aBody, { "", "000013", "00639", "ARGENTINA", "063", "AR" } )
	aAdd( aBody, { "", "000014", "00647", "ARMENIA, REPUBLICA DA", "064", "AM" } )
	aAdd( aBody, { "", "000015", "00655", "ARUBA", "065", "AW" } )
	aAdd( aBody, { "", "000016", "00698", "AUSTRALIA", "069", "AU" } )
	aAdd( aBody, { "", "000017", "00728", "AUSTRIA", "072","AT" } )
	aAdd( aBody, { "", "000018", "00736", "AZERBAIJAO, REPUBLICA DO", "073","AZ" } )
	aAdd( aBody, { "", "000019", "00779", "BAHAMAS, ILHAS", "077", "BS" } )
	aAdd( aBody, { "", "000020", "00809", "BAHREIN, ILHAS", "080", "BH" } )
	aAdd( aBody, { "", "000021", "00817", "BANGLADESH", "081", "BD" } )
	aAdd( aBody, { "", "000022", "00833", "BARBADOS", "083","BB" } )
	aAdd( aBody, { "", "000023", "00850", "BELARUS, REPUBLICA DA", "085", "BY" } )
	aAdd( aBody, { "", "000024", "00876", "BELGICA", "087", "BE" } )
	aAdd( aBody, { "", "000025", "00884", "BELIZE", "088", "BZ" } )
	aAdd( aBody, { "", "000026", "00906", "BERMUDAS", "090", "BM" } )
	aAdd( aBody, { "", "000027", "00930", "MIANMAR (BIRMANIA)", "093", "" } )
	aAdd( aBody, { "", "000028", "00973", "BOLIVIA", "097", "BO" } )
	aAdd( aBody, { "", "000029", "00981", "BOSNIA-HERZEGOVINA (REPUBLICA DA)", "098", "BA" } )
	aAdd( aBody, { "", "000030", "01015", "BOTSUANA", "101","BW" } )
	aAdd( aBody, { "", "000031", "01082", "BRUNEI", "108", "BN" } )
	aAdd( aBody, { "", "000032", "01112", "BULGARIA, REPUBLICA DA", "111", "BG" } )
	aAdd( aBody, { "", "000033", "01155", "BURUNDI", "115", "BI" } )
	aAdd( aBody, { "", "000034", "01198", "BUTAO", "119", "BT" } )
	aAdd( aBody, { "", "000035", "01279", "CABO VERDE, REPUBLICA DE", "127", "CV" } )
	aAdd( aBody, { "", "000036", "01376", "CAYMAN, ILHAS", "137", "KY" } )
	aAdd( aBody, { "", "000037", "01414", "CAMBOJA", "141","KH" } )
	aAdd( aBody, { "", "000038", "01457", "CAMAROES", "145","CM" } )
	aAdd( aBody, { "", "000039", "01490", "CANADA", "149", "CA" } )
	aAdd( aBody, { "", "000040", "01504", "GUERNSEY, ILHA DO CANAL (INCLUI ALDERNEY E SARK)", "150", "GG" } )
	aAdd( aBody, { "", "000041", "01508", "JERSEY, ILHA DO CANAL", "150", "JE" } )
	aAdd( aBody, { "", "000042", "01511", "CANARIAS, ILHAS", "151", "" } )
	aAdd( aBody, { "", "000043", "01538", "CAZAQUISTAO, REPUBLICA DO", "153", "KZ" } )
	aAdd( aBody, { "", "000044", "01546", "CATAR", "154", "" } )
	aAdd( aBody, { "", "000045", "01589", "CHILE", "158", "CL" } )
	aAdd( aBody, { "", "000046", "01600", "CHINA, REPUBLICA POPULAR", "160", "CN" } )
	aAdd( aBody, { "", "000047", "01619", "FORMOSA (TAIWAN)", "161", "TW" } )
	aAdd( aBody, { "", "000048", "01635", "CHIPRE", "163", "CY" } )
	aAdd( aBody, { "", "000049", "01651", "COCOS(KEELING),ILHAS", "165", "CC" } )
	aAdd( aBody, { "", "000050", "01694", "COLOMBIA", "169", "CO" } )
	aAdd( aBody, { "", "000051", "01732", "COMORES, ILHAS", "173", "KM" } )
	aAdd( aBody, { "", "000052", "01775", "CONGO", "177", "CG" } )
	aAdd( aBody, { "", "000053", "01830", "COOK, ILHAS", "183", "CK" } )
	aAdd( aBody, { "", "000054", "01872", "COREIA, REP.POP.DEMOCRATICA", "187", "KP" } )
	aAdd( aBody, { "", "000055", "01902", "COREIA, REPUBLICA DA", "190", "KR" } )
	aAdd( aBody, { "", "000056", "01937", "COSTA DO MARFIM", "193", "CI" } )
	aAdd( aBody, { "", "000057", "01953", "CROACIA (REPUBLICA DA)", "195", "HR" } )
	aAdd( aBody, { "", "000058", "01961", "COSTA RICA", "196", "CR" } )
	aAdd( aBody, { "", "000059", "01988", "COVEITE", "198", "" } )
	aAdd( aBody, { "", "000060", "01996", "CUBA", "199", "CU" } )
	aAdd( aBody, { "", "000061", "02291", "BENIN", "229", "BJ" } )
	aAdd( aBody, { "", "000062", "02321", "DINAMARCA", "232", "DK" } )
	aAdd( aBody, { "", "000063", "02356", "DOMINICA,ILHA", "235", "DM" } )
	aAdd( aBody, { "", "000064", "", "DUBAI", "237", "" } )
	aAdd( aBody, { "", "000065", "02399", "EQUADOR", "239", "EC" } )
	aAdd( aBody, { "", "000066", "02402", "EGITO", "240", "EG" } )
	aAdd( aBody, { "", "000067", "02437", "ERITREIA", "243", "ER" } )
	aAdd( aBody, { "", "000068", "02445", "EMIRADOS ARABES UNIDOS", "244", "AE" } )
	aAdd( aBody, { "", "000069", "02453", "ESPANHA", "245", "ES" } )
	aAdd( aBody, { "", "000070", "02461", "ESLOVENIA, REPUBLICA DA", "246", "SI" } )
	aAdd( aBody, { "", "000071", "02470", "ESLOVACA, REPUBLICA", "247","" } )
	aAdd( aBody, { "", "000072", "02496", "ESTADOS UNIDOS", "249", "US" } )
	aAdd( aBody, { "", "000073", "02518", "ESTONIA, REPUBLICA DA", "251", "EE" } )
	aAdd( aBody, { "", "000074", "02534", "ETIOPIA", "253", "ET" } )
	aAdd( aBody, { "", "000075", "02550", "FALKLAND (ILHAS MALVINAS)", "255", "FK" } )
	aAdd( aBody, { "", "000076", "02593", "FEROE, ILHAS", "259", "" } )
	aAdd( aBody, { "", "000077", "", "FEZZAN", "263", "" } )
	aAdd( aBody, { "", "000078", "02674", "FILIPINAS", "267", "PH" } )
	aAdd( aBody, { "", "000079", "02712", "FINLANDIA", "271", "FI" } )
	aAdd( aBody, { "", "000080", "02755", "FRANCA", "275", "FR" } )
	aAdd( aBody, { "", "000081", "02810", "GABAO", "281", "GA" } )
	aAdd( aBody, { "", "000082", "02852", "GAMBIA", "285", "GM" } )
	aAdd( aBody, { "", "000083", "02895", "GANA", "289", "GH" } )
	aAdd( aBody, { "", "000084", "02917", "GEORGIA, REPUBLICA DA", "291", "GE" } )
	aAdd( aBody, { "", "000085", "02933", "GIBRALTAR", "293", "GI" } )
	aAdd( aBody, { "", "000086", "02976", "GRANADA", "297", "GD" } )
	aAdd( aBody, { "", "000087", "03018", "GRECIA", "301", "GR" } )
	aAdd( aBody, { "", "000088", "03050", "GROENLANDIA", "305", "" } )
	aAdd( aBody, { "", "000089", "03093", "GUADALUPE", "309", "GP" } )
	aAdd( aBody, { "", "000090", "03131", "GUAM", "313", "GU" } )
	aAdd( aBody, { "", "000091", "03174", "GUATEMALA", "317","GT" } )
	aAdd( aBody, { "", "000092", "03255", "GUIANA FRANCESA", "325", "GF" } )
	aAdd( aBody, { "", "000093", "03298", "GUINE", "329", "GN" } )
	aAdd( aBody, { "", "000094", "03310", "GUINE-EQUATORIAL", "331", "GQ" } )
	aAdd( aBody, { "", "000095", "03344", "GUINE-BISSAU", "334", "GW" } )
	aAdd( aBody, { "", "000096", "03379", "GUIANA", "337", "GY" } )
	aAdd( aBody, { "", "000097", "03417", "HAITI", "341", "HT" } )
	aAdd( aBody, { "", "000098", "03450", "HONDURAS", "345", "HN" } )
	aAdd( aBody, { "", "000099", "03514", "HONG KONG", "351", "HK" } )
	aAdd( aBody, { "", "000100", "03557", "HUNGRIA, REPUBLICA DA", "355", "HU" } )
	aAdd( aBody, { "", "000101", "03573", "IEMEN", "357", "YE" } )
	aAdd( aBody, { "", "000102", "03595", "MAN, ILHA DE", "359", "" } )
	aAdd( aBody, { "", "000103", "03611", "INDIA", "361", "IN" } )
	aAdd( aBody, { "", "000104", "03654", "INDONESIA", "365", "ID" } )
	aAdd( aBody, { "", "000105", "", "INGLATERRA", "367", "" } )
	aAdd( aBody, { "", "000106", "03697", "IRAQUE", "369", "IQ" } )
	aAdd( aBody, { "", "000107", "03727", "IRA, REPUBLICA ISLAMICA DO", "372", "IR" } )
	aAdd( aBody, { "", "000108", "03751", "IRLANDA", "375", "IE" } )
	aAdd( aBody, { "", "000109", "03794", "ISLANDIA", "379", "IS" } )
	aAdd( aBody, { "", "000110", "03832", "ISRAEL", "383", "IL" } )
	aAdd( aBody, { "", "000111", "03867", "ITALIA", "386", "IT" } )
	aAdd( aBody, { "", "000112", "", "IUGOSLAVIA, REP.FED.DA", "388", "" } )
	aAdd( aBody, { "", "000113", "03913", "JAMAICA", "391", "JM" } )
	aAdd( aBody, { "", "000114", "03964", "JOHNSTON, ILHAS", "396", "" } )
	aAdd( aBody, { "", "000115", "03999", "JAPAO", "399", "JP" } )
	aAdd( aBody, { "", "000116", "04030", "JORDANIA", "403", "JO" } )
	aAdd( aBody, { "", "000117", "04111", "KIRIBATI", "411","KI" } )
	aAdd( aBody, { "", "000118", "04200", "LAOS, REP.POP.DEMOCR.DO", "420", "LA" } )
	aAdd( aBody, { "", "000119", "", "LEBUAN,ILHAS", "423", "" } )
	aAdd( aBody, { "", "000120", "04235", "LEBUAN,ILHAS", "423", "" } )
	aAdd( aBody, { "", "000121", "04260", "LESOTO", "426", "LS" } )
	aAdd( aBody, { "", "000122", "04278", "LETONIA, REPUBLICA DA", "427", "" } )
	aAdd( aBody, { "", "000123", "04316", "LIBANO", "431", "LB" } )
	aAdd( aBody, { "", "000124", "04340", "LIBERIA", "434", "LR" } )
	aAdd( aBody, { "", "000125", "04383", "LIBIA", "438", "LY" } )
	aAdd( aBody, { "", "000126", "04405", "LIECHTENSTEIN", "440", "LI" } )
	aAdd( aBody, { "", "000127", "04421", "LITUANIA, REPUBLICA DA", "442", "LT" } )
	aAdd( aBody, { "", "000128", "04456", "LUXEMBURGO", "445", "LU" } )
	aAdd( aBody, { "", "000129", "04472", "MACAU", "447", "MO" } )
	aAdd( aBody, { "", "000130", "04499", "MACEDONIA, ANT.REP.IUGOSLAVA", "449", "MK" } )
	aAdd( aBody, { "", "000131", "04502", "MADAGASCAR", "450","MG" } )
	aAdd( aBody, { "", "000132", "04525", "MADEIRA, ILHA DA", "452", "" } )
	aAdd( aBody, { "", "000133", "04553", "MALASIA", "455", "MY" } )
	aAdd( aBody, { "", "000134", "04588", "MALAVI", "458", "" } )
	aAdd( aBody, { "", "000135", "04618", "MALDIVAS", "461", "MV" } )
	aAdd( aBody, { "", "000136", "04642", "MALI", "464", "ML" } )
	aAdd( aBody, { "", "000137", "04677", "MALTA", "467", "MT" } )
	aAdd( aBody, { "", "000138", "04723", "MARIANAS DO NORTE", "472", "MP" } )
	aAdd( aBody, { "", "000139", "04740", "MARROCOS", "474", "MA" } )
	aAdd( aBody, { "", "000140", "04766", "MARSHALL,ILHAS", "476", "MH" } )
	aAdd( aBody, { "", "000141", "04774", "MARTINICA", "477", "MQ" } )
	aAdd( aBody, { "", "000142", "04855", "MAURICIO", "485", "MU" } )
	aAdd( aBody, { "", "000143", "04880", "MAURITANIA", "488", "MR" } )
	aAdd( aBody, { "", "000144", "04901", "MIDWAY, ILHAS", "490", "" } )
	aAdd( aBody, { "", "000145", "04936", "MEXICO", "493", "MX" } )
	aAdd( aBody, { "", "000146", "04944", "MOLDAVIA, REPUBLICA DA", "494", "" } )
	aAdd( aBody, { "", "000147", "04952", "MONACO", "495", "MC" } )
	aAdd( aBody, { "", "000148", "04979", "MONGOLIA", "497", "MN" } )
	aAdd( aBody, { "", "000149", "04985", "MONTENEGRO", "498", "ME" } )
	aAdd( aBody, { "", "000150", "04995", "MICRONESIA", "499", "FM" } )
	aAdd( aBody, { "", "000151", "05010", "MONTSERRAT,ILHAS", "501", "MS" } )
	aAdd( aBody, { "", "000152", "05053", "MOCAMBIQUE", "505", "MZ" } )
	aAdd( aBody, { "", "000153", "05070", "NAMIBIA", "507", "NA" } )
	aAdd( aBody, { "", "000154", "05088", "NAURU", "508", "NR" } )
	aAdd( aBody, { "", "000155", "05118", "CHRISTMAS,ILHA (NAVIDAD)", "511", "" } )
	aAdd( aBody, { "", "000156", "05177", "NEPAL", "517", "NP" } )
	aAdd( aBody, { "", "000157", "05215", "NICARAGUA", "521", "NI" } )
	aAdd( aBody, { "", "000158", "05258", "NIGER", "525", "NE" } )
	aAdd( aBody, { "", "000159", "05282", "NIGERIA", "528", "NG" } )
	aAdd( aBody, { "", "000160", "05312", "NIUE,ILHA", "531", "NU" } )
	aAdd( aBody, { "", "000161", "05355", "NORFOLK,ILHA", "535", "NF" } )
	aAdd( aBody, { "", "000162", "05380", "NORUEGA", "538", "NO" } )
	aAdd( aBody, { "", "000163", "05428", "NOVA CALEDONIA", "542", "" } )
	aAdd( aBody, { "", "000164", "05452", "PAPUA NOVA GUINE", "545", "PG" } )
	aAdd( aBody, { "", "000165", "05487", "NOVA ZELANDIA", "548", "NZ" } )
	aAdd( aBody, { "", "000166", "05517", "VANUATU", "551", "VU" } )
	aAdd( aBody, { "", "000167", "05568", "OMA", "556", "OM" } )
	aAdd( aBody, { "", "000168", "", "PACIFICO, ILHAS DO (ADMINIST. DOS EUA)", "563", "" } )
	aAdd( aBody, { "", "000169", "05665", "PACIFICO,ILHAS DO (POSSESSAO DOS EUA)", "566", "" } )
	aAdd( aBody, { "", "000170", "05738", "PAISES BAIXOS (HOLANDA)", "573", "NL" } )
	aAdd( aBody, { "", "000171", "05754", "PALAU", "575", "PW" } )
	aAdd( aBody, { "", "000172", "05762", "PAQUISTAO", "576", "PK" } )
	aAdd( aBody, { "", "000173", "05800", "PANAMA", "580", "PA" } )
	aAdd( aBody, { "", "000174", "05860", "PARAGUAI", "586", "PY" } )
	aAdd( aBody, { "", "000175", "05894", "PERU", "589", "PE" } )
	aAdd( aBody, { "", "000176", "05932", "PITCAIRN,ILHA", "593", "PN" } )
	aAdd( aBody, { "", "000177", "05991", "POLINESIA FRANCESA", "599","PF" } )
	aAdd( aBody, { "", "000178", "06033", "POLONIA, REPUBLICA DA", "603", "PL" } )
	aAdd( aBody, { "", "000179", "06076", "PORTUGAL", "607", "PT" } )
	aAdd( aBody, { "", "000180", "06114", "PORTO RICO", "611", "PR" } )
	aAdd( aBody, { "", "000181", "06238", "QUENIA", "623", "" } )
	aAdd( aBody, { "", "000182", "06254", "QUIRGUIZ, REPUBLICA", "625", "" } )
	aAdd( aBody, { "", "000183", "06289", "REINO UNIDO", "628", "GB" } )
	aAdd( aBody, { "", "000184", "06408", "REPUBLICA CENTRO-AFRICANA", "640", "CF" } )
	aAdd( aBody, { "", "000185", "06475", "REPUBLICA DOMINICANA", "647", "DO" } )
	aAdd( aBody, { "", "000186", "", "PROVISAO DE NAVIOS E AERONAVES", "990", "" } )
	aAdd( aBody, { "", "000187", "06602", "REUNIAO, ILHA", "660", "RE" } )
	aAdd( aBody, { "", "000188", "06653", "ZIMBABUE", "665", "ZW" } )
	aAdd( aBody, { "", "000189", "06700", "ROMENIA", "670", "RO" } )
	aAdd( aBody, { "", "000190", "06750", "RUANDA", "675", "RW" } )
	aAdd( aBody, { "", "000191", "06769", "RUSSIA, FEDERACAO DA", "676", "RU" } )
	aAdd( aBody, { "", "000192", "06777", "SALOMAO, ILHAS", "677", "SB" } )
	aAdd( aBody, { "", "000193", "06781", "SAINT KITTS E NEVIS", "678", "" } )
	aAdd( aBody, { "", "000194", "06858", "SAARA OCIDENTAL", "685", "EH" } )
	aAdd( aBody, { "", "000195", "06874", "EL SALVADOR", "687", "SV" } )
	aAdd( aBody, { "", "000196", "06904", "SAMOA", "690", "WS" } )
	aAdd( aBody, { "", "000197", "06912", "SAMOA AMERICANA", "691", "AS" } )
	aAdd( aBody, { "", "000198", "06955", "SAO CRISTOVAO E NEVES,ILHAS", "695", "KN" } )
	aAdd( aBody, { "", "000199", "06971", "SAN MARINO", "697", "SM" } )
	aAdd( aBody, { "", "000200", "07005", "SAO PEDRO E MIQUELON", "700", "PM" } )
	aAdd( aBody, { "", "000201", "07056", "SAO VICENTE E GRANADINAS", "705", "VC" } )
	aAdd( aBody, { "", "000202", "07102", "SANTA HELENA", "710", "SH" } )
	aAdd( aBody, { "", "000203", "07153", "SANTA LUCIA", "715", "LC" } )
	aAdd( aBody, { "", "000204", "07285", "SENEGAL", "728", "SN" } )
	aAdd( aBody, { "", "000205", "07315", "SEYCHELLES", "731", "SC" } )
	aAdd( aBody, { "", "000206", "07358", "SERRA LEOA", "735", "SL" } )
	aAdd( aBody, { "", "000207", "07370", "SERVIA", "737", "RS" } )
	aAdd( aBody, { "", "000208", "07412", "CINGAPURA", "741", "SG" } )
	aAdd( aBody, { "", "000209", "07447", "SIRIA, REPUBLICA ARABE DA", "744", "SY" } )
	aAdd( aBody, { "", "000210", "07480", "SOMALIA", "748", "SO" } )
	aAdd( aBody, { "", "000211", "07501", "SRI LANKA", "750", "LK" } )
	aAdd( aBody, { "", "000212", "07544", "SUAZILANDIA", "754", "SZ" } )
	aAdd( aBody, { "", "000213", "07560", "AFRICA DO SUL", "756", "ZA" } )
	aAdd( aBody, { "", "000214", "07595", "SUDAO", "759", "SD" } )
	aAdd( aBody, { "", "000215", "07641", "SUECIA", "764", "SE" } )
	aAdd( aBody, { "", "000216", "07676", "SUICA", "767", "CH" } )
	aAdd( aBody, { "", "000217", "07706", "SURINAME", "770", "SR" } )
	aAdd( aBody, { "", "000218", "07722", "TADJIQUISTAO, REPUBLICA DO", "772", "TJ" } )
	aAdd( aBody, { "", "000219", "07765", "TAILANDIA", "776", "TH" } )
	aAdd( aBody, { "", "000220", "07803", "TANZANIA, REP.UNIDA DA", "780", "TZ" } )
	aAdd( aBody, { "", "000221", "07820", "TERRITORIO BRIT.OC.INDICO", "782", "" } )
	aAdd( aBody, { "", "000222", "07838", "DJIBUTI", "783", "DJ" } )
	aAdd( aBody, { "", "000223", "07889", "CHADE", "788", "TD" } )
	aAdd( aBody, { "", "000224", "07919", "TCHECA, REPUBLICA", "791", "CZ" } )
	aAdd( aBody, { "", "000225", "07951", "TIMOR LESTE", "795", "TL" } )
	aAdd( aBody, { "", "000226", "08001", "TOGO", "800", "TG" } )
	aAdd( aBody, { "", "000227", "08052", "TOQUELAU,ILHAS", "805", "" } )
	aAdd( aBody, { "", "000228", "08109", "TONGA", "810", "TO" } )
	aAdd( aBody, { "", "000229", "08150", "TRINIDAD E TOBAGO", "815", "TT" } )
	aAdd( aBody, { "", "000230", "08206", "TUNISIA", "820", "TN" } )
	aAdd( aBody, { "", "000231", "08230", "TURCAS E CAICOS,ILHAS", "823", "TC" } )
	aAdd( aBody, { "", "000232", "08249", "TURCOMENISTAO, REPUBLICA DO", "824", "TM" } )
	aAdd( aBody, { "", "000233", "08273", "TURQUIA", "827", "TR" } )
	aAdd( aBody, { "", "000234", "08281", "TUVALU", "828", "TV" } )
	aAdd( aBody, { "", "000235", "08311", "UCRANIA", "831", "UA" } )
	aAdd( aBody, { "", "000236", "08338", "UGANDA", "833", "UG" } )
	aAdd( aBody, { "", "000237", "08451", "URUGUAI", "845", "UY" } )
	aAdd( aBody, { "", "000238", "08478", "UZBEQUISTAO, REPUBLICA DO", "847", "UZ" } )
	aAdd( aBody, { "", "000239", "08486", "VATICANO, EST.DA CIDADE DO", "848", "VA" } )
	aAdd( aBody, { "", "000240", "08508", "VENEZUELA", "850", "VE" } )
	aAdd( aBody, { "", "000241", "08583", "VIETNA", "858", "VN" } )
	aAdd( aBody, { "", "000242", "08630", "VIRGENS,ILHAS (BRITANICAS)", "863", "VG" } )
	aAdd( aBody, { "", "000243", "08664", "VIRGENS,ILHAS (E.U.A.)", "866", "VI" } )
	aAdd( aBody, { "", "000244", "08702", "FIJI", "870", "FJ" } )
	aAdd( aBody, { "", "000245", "08737", "WAKE, ILHA", "873", "" } )
	aAdd( aBody, { "", "000246", "", "WALLIS E FUTUNA, ILHAS", "875", "WF" } )
	aAdd( aBody, { "", "000247", "08885", "CONGO, REPUBLICA DEMOCRATICA DO", "888", "CD" } )
	aAdd( aBody, { "", "000248", "08907", "ZAMBIA", "890", "ZM" } )
	aAdd( aBody, { "", "000249", "", "BANCOS CENTRAIS", "995", "" } )
	aAdd( aBody, { "", "000250", "", "ORGANIZACOES INTERNACIONAIS", "997", "" } )
	aAdd( aBody, { "", "000251", "", "DELEGACAO ESPECIAL DA PALESTINA", "998", "" } )
	aAdd( aBody, { "", "000252", "", "A DESIGNAR", "994", "" } )
	aAdd( aBody, { "", "000253", "", "JAMAICA", "002", "" } )
	aAdd( aBody, { "", "000254", "", "ANTARTIDA", "", "AQ" } )
	aAdd( aBody, { "", "000255", "", "ALAND, ILHAS", "", "AX" } )
	aAdd( aBody, { "", "000256", "", "SAO BARTOLOMEU", "", "BL" } )
	aAdd( aBody, { "", "000257", "", "BOUVET, ILHA (TERRITORIO DA NORUEGA)", "", "BV" } )
	aAdd( aBody, { "", "000258", "", "NATAL, ILHA", "", "CX" } )
	aAdd( aBody, { "", "000259", "", "FAROES, ILHA", "", "FO" } )
	aAdd( aBody, { "", "000260", "", "GROELANDIA", "", "GL" } )
	aAdd( aBody, { "", "000261", "", "GEORGIA DO SUL E SANDWICH DO SUL, ILHA", "", "GS" } )
	aAdd( aBody, { "", "000262", "", "HEARD E MCDONALD (TERRITORIO DA AUSTRALIA)", "", "HM" } )
	aAdd( aBody, { "", "000263", "", "HOMEM, ILHA DO", "", "IM" } )
	aAdd( aBody, { "", "000264", "07820", "TERRITORIO BRITANICO DO OCEANO INDICO", "782", "IO" } )
	aAdd( aBody, { "", "000265", "", "KENIA", "", "KE" } )
	aAdd( aBody, { "", "000266", "", "KYRGYZSTAN", "", "KG" } )
	aAdd( aBody, { "", "000267", "", "KUAIT", "", "KW" } )
	aAdd( aBody, { "", "000268", "", "LATVIA", "", "LV" } )
	aAdd( aBody, { "", "000269", "", "MOLDOVA", "", "MD" } )
	aAdd( aBody, { "", "000270", "", "SAO MARTIM", "", "MF" } )
	aAdd( aBody, { "", "000271", "", "MYANMA (EX-BURMA)", "", "MM" } )
	aAdd( aBody, { "", "000272", "", "MALAUI", "", "MW" } )
	aAdd( aBody, { "", "000273", "", "TERRITORIOS PALESTINOS OCUPADOS", "", "PS" } )
	aAdd( aBody, { "", "000274", "", "QATAR", "", "QA" } )
	aAdd( aBody, { "", "000275", "", "SVALBARD E JAN MAYEN, ILHAS", "", "SJ" } )
	aAdd( aBody, { "", "000276", "", "ESLOVAQUIA", "", "SK" } )
	aAdd( aBody, { "", "000277", "07200", "SAO TOME E PRINCIPE", "720", "ST" } )
	aAdd( aBody, { "", "000278", "", "TERRITORIOS DO SUL DA FRANCA", "", "TF" } )
	aAdd( aBody, { "", "000279", "", "TOKELAU, ILHAS", "", "TK" } )
	aAdd( aBody, { "", "000280", "", "ESTADOS UNIDOS, ILHAS MENORES DOS", "", "UM" } )
	aAdd( aBody, { "", "000281", "", "MAYOTTE", "", "YT" } )
	

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )