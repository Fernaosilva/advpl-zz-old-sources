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

nVerAtu := 1016.02

If nVerEmp < nVerAtu
	aAdd( aHeader, "C08_FILIAL" )
	aAdd( aHeader, "C08_ID" )
	aAdd( aHeader, "C08_CODIGO" )
	aAdd( aHeader, "C08_DESCRI" )
	aAdd( aHeader, "C08_PAISSX" )
	aAdd( aHeader, "C08_CODANP" )
	aAdd( aHeader, "C08_SIGLA2" )
	aAdd( aHeader, "C08_JURIDI" )
	
	aAdd( aBody, { "", "000252", ""		,    "A DESIGNAR"							, "994", ""		, "" ,  ""  	}  )
	aAdd( aBody, { "", "000002", "00132", "AFEGANISTAO"							, "013", "116"	, "AF", "AF" 	}  )
	aAdd( aBody, { "", "000213", "07560", "AFRICA DO SUL"						, "756", "167"	, "ZA", "ZA"  }  )
	aAdd( aBody, { "", "000003", "00175", "ALBANIA, REPUBLICA DA"				, "017", "272"	, "AL", "AL"  }  )
	aAdd( aBody, { "", "000004", "00230", "ALEMANHA"						 		, "023", "9904"	, "DE", "DE"  }  )
	aAdd( aBody, { "", "000006", "00370", "ANDORRA"								, "037", "493"	, "AD", "AD" 	}  )
	aAdd( aBody, { "", "000007", "00400", "ANGOLA"								, "040", "558"	, "AO", "AO" 	}  )
	aAdd( aBody, { "", "000008", "00418", "ANGUILLA"								, "041", "9905" 	, "AI", "AI"  }  )
	aAdd( aBody, { "", "000009", "00434", "ANTIGUA E BARBUDA"					, "043", "9906" 	, "AG", "AG"  }  )
	aAdd( aBody, { "", "000010", "00477", "ANTILHAS HOLANDESAS"					, "047", "574"	, "AN", "AN" 	}  )
	aAdd( aBody, { "", "000011", "00531", "ARABIA SAUDITA"						, "053", "604"	, "SA", "SA"  }  )
	aAdd( aBody, { "", "000012", "00590", "ARGELIA"								, "059", "655"	, "DZ", "DZ"  }  )
	aAdd( aBody, { "", "000013", "00639", "ARGENTINA"							, "063", "728"	, "AR", "AR"  }  )
	aAdd( aBody, { "", "000014", "00647", "ARMENIA, REPUBLICA DA"				, "064", "779"	, "AM", "AM"  }  )
	aAdd( aBody, { "", "000015", "00655", "ARUBA"									, "065", "9907"	, "AW", "AW"  }  )
	aAdd( aBody, { "", "000016", "00698", "AUSTRALIA"							, "069", "825"	, "AU", "AU"  }  )
	aAdd( aBody, { "", "000017", "00728", "AUSTRIA"								, "072", "884"	, "AT", "AT"  }  )
	aAdd( aBody, { "", "000018", "00736", "AZERBAIJAO, REPUBLICA DO"			, "073", "930"	, "AZ", "AZ"  }  )
	aAdd( aBody, { "", "000019", "00779", "BAHAMAS, ILHAS"						, "077", "981"	, "BS", "BS" 	}  )
	aAdd( aBody, { "", "000020", "00809", "BAHREIN, ILHAS"						, "080", "1058" 	, "BH", "BH"  }  )
	aAdd( aBody, { "", "000021", "00817", "BANGLADESH"							, "081", "1104" 	, "BD", "BD"  }  )
	aAdd( aBody, { "", "000022", "00833", "BARBADOS"								, "083", "1155" 	, "BB", "BB"  }  )
	aAdd( aBody, { "", "000023", "00850", "BELARUS, REPUBLICA DA"				, "085", "9908" 	, "BY", "BY"  }  )
	aAdd( aBody, { "", "000024", "00876", "BELGICA"								, "087", "1228" 	, "BE", "BE"  }  )
	aAdd( aBody, { "", "000025", "00884", "BELIZE" 								, "088", "9909" 	, "BZ", "BZ"  }  )
	aAdd( aBody, { "", "000061", "02291", "BENIN"									, "229", "1279" 	, "BJ", "BJ"  }  )
	aAdd( aBody, { "", "000026", "00906", "BERMUDAS"								, "090", "1295"	, "BM", "BM"  }  )
	aAdd( aBody, { "", "000028", "00973", "BOLIVIA"								, "097", "1430" 	, "BO", "BO"  }  )
	aAdd( aBody, { "", "000029", "00981", "BOSNIA-HERZEGOVINA (REPUBLICA DA)"	, "098", "9910" 	, "BA", "BA" 	}  )
	aAdd( aBody, { "", "000030", "01015", "BOTSUANA"								, "101", "1481" 	, "BW", "BW"  }  )
	aAdd( aBody, { "", "000001", "01058", "BRASIL"								, "105", "1554"	, "BR", "BR"  }  )
	aAdd( aBody, { "", "000031", "01082", "BRUNEI"								, "108", "1589" 	, "BN", "BN"  }  )
	aAdd( aBody, { "", "000032", "01112", "BULGARIA, REPUBLICA DA"				, "111", "1600" 	, "BG", "BG"  }  )
	aAdd( aBody, { "", "000005", "00310", "BURKINA FASO"							, "031", "9911"	, "BF", "BF"  }  )
	aAdd( aBody, { "", "000033", "01155", "BURUNDI"								, "115", "1651" 	, "BI", "BI"  }  )
	aAdd( aBody, { "", "000034", "01198", "BUTAO"									, "119", "1716" 	, "BT", "BT"  }  )
	aAdd( aBody, { "", "000249", ""		, "BANCOS CENTRAIS"						, "995", ""		, ""  , ""		}  )
	aAdd( aBody, { "", "000035", "01279", "CABO VERDE, REPUBLICA DE"			, "127", "1767" 	, "CV", "CV"  }  )
	aAdd( aBody, { "", "000036", "01376", "CAYMAN, ILHAS"						, "137", "1996"	, "KY", "KY"  }  )
	aAdd( aBody, { "", "000037", "01414", "CAMBOJA" 								, "141", "1872" 	, "KH", "KH"  }  )
	aAdd( aBody, { "", "000038", "01457", "CAMAROES"								, "145", "1813" 	, "CM", "CM"  }  )
	aAdd( aBody, { "", "000039", "01490", "CANADA"								, "149", "1929" 	, "CA", "CA"  }  )
	aAdd( aBody, { "", "000042", "01511", "CANARIAS, ILHAS"						, "151", "9912" 	, "IC", "IC"  }  )
	aAdd( aBody, { "", "000043", "01538", "CAZAQUISTAO,REPUBLICA DO"			, "153", "1988" 	, "KZ", "KZ"  }  )
	aAdd( aBody, { "", "000044", "01546", "CATAR"									, "154", "9913" 	, "QA", "QA"  }  )
	aAdd( aBody, { "", "000045", "01589", "CHILE"									, "158", "2097" 	, "CL", "CL"  }  )
	aAdd( aBody, { "", "000046", "01600", "CHINA, REPUBLICA POPULAR"			, "160", "2143" 	, "CN", "CN"  }  )
	aAdd( aBody, { "", "000048", "01635", "CHIPRE"								, "163", "2208" 	, "CY", "CY"  }  )
	aAdd( aBody, { "", "000049", "01651", "COCOS(KEELING),ILHAS"				, "165", "9915" 	, "CC", "CC"  }  )
	aAdd( aBody, { "", "000050", "01694", "COLOMBIA"								, "169", "2305" 	, "CO", "CO"  }  )
	aAdd( aBody, { "", "000052", ""		, "CONGO"									, "177", "2364" 	, "CG", "CG"  }  )
	aAdd( aBody, { "", "000257", "01775", "CONGO, REPUBLICA DO"					, ""   , "9917"	, ""  , ""  	}  )
	aAdd( aBody, { "", "000247", "08885", "CONGO, REPUBLICA DEMOCRATICA DO"	, "888", "9916" 	, "CD", "CD"  }  )
	aAdd( aBody, { "", "000053", "01830", "COOK, ILHAS"							, "183", "9918" 	, "CK", "CK"  }  )
	aAdd( aBody, { "", "000054", "01872", "COREIA, REP.POP.DEMOCRATICA"		, "187", "9919" 	, "KP", "KP"  }  )
	aAdd( aBody, { "", "000055", "01902", "COREIA, REPUBLICA DA"				, "190", "9920" 	, "KR", "KR"  }  )
	aAdd( aBody, { "", "000056", "01937", "COSTA DO MARFIM"						, "193", "2534" 	, "CI", "CI"  }  )
	aAdd( aBody, { "", "000057", "01953", "CROACIA (REPUBLICA DA)"				, "195", "9922" 	, "HR", "HR"  }  )
	aAdd( aBody, { "", "000058", "01961", "COSTA RICA"							, "196", "2585" 	, "CR", "CR"  }  )
	aAdd( aBody, { "", "000059", "01988", "COVEITE"								, "198", "9921" 	, ""  , ""	  	}  )
	aAdd( aBody, { "", "000060", "01996", "CUBA"									, "199", "2631" 	, "CU", "CU"  }  )
	aAdd( aBody, { "", "000155", "05118", "CHRISTMAS,ILHA (NAVIDAD)"			, "511", "9914" 	, "CX", "CX"  }  )
	aAdd( aBody, { "", "000208", "07412", "SINGAPURA"							, "741", "2259" 	, "SG", "SG" 	}  )
	aAdd( aBody, { "", "000223", "07889", "CHADE"									, "788", "2046" 	, "TD", "TD" 	}  )
	aAdd( aBody, { "", "000062", "02321", "DINAMARCA"	 						, "232", "2690" 	, "DK", "DK"  }  )
	aAdd( aBody, { "", "000063", "02356", "DOMINICA,ILHA"						, "235", "2801" 	, "DM", "DM"  }  )
	aAdd( aBody, { "", "000222", "07838", "DJIBUTI"								, "783", "2747"	, "DJ", "DJ"  }  )
	aAdd( aBody, { "", "000064", ""		, "DUBAI"		 							, "237", ""		, ""  , ""  	}  )
	aAdd( aBody, { "", "000251", ""		, "DELEGACAO ESPECIAL DA PALESTINA"	, "998", ""		, ""  , ""  	}  )
	aAdd( aBody, { "", "000065", "02399", "EQUADOR"								, "239", "3034" 	, "EC", "EC"  }  )
	aAdd( aBody, { "", "000066", "02402", "EGITO"									, "240", "2917" 	, "EG", "EG"  }  )
	aAdd( aBody, { "", "000067", "02437", "ERITREIA"								, "243", "9924" 	, "ER", "ER"  }  )
	aAdd( aBody, { "", "000068", "02445", "EMIRADOS ARABES UNIDOS"				, "244", "9923" 	, "AE", "AE"  }  )
	aAdd( aBody, { "", "000069", "02453", "ESPANHA"								, "245", "3131" 	, "ES", "ES"  }  )
	aAdd( aBody, { "", "000071", "02470", "ESLOVACA, REPUBLICA"					, "247", "9925" 	, "SK", "SK" 	}  )
	aAdd( aBody, { "", "000070", "02461", "ESLOVENIA, REPUBLICA DA"			, "246", "9926" 	, "SI", "SI"  }  )
	aAdd( aBody, { "", "000072", "02496", "ESTADOS UNIDOS"						, "249", "3190" 	, "US", "US"  }  )
	aAdd( aBody, { "", "000073", "02518", "ESTONIA, REPUBLICA DA"				, "251", "3247" 	, "EE", "EE"  }  )
	aAdd( aBody, { "", "000074", "02534", "ETIOPIA"								, "253", "3301" 	, "ET", "ET"  }  )
	aAdd( aBody, { "", "000195", "06874", "EL SALVADOR"							, "687", "2976" 	, "SV", "SV"  }  )
	aAdd( aBody, { "", "000075", "02550", "FALKLAND (ILHAS MALVINAS)"			, "255", "9927" 	, "FK", "FK"  }  )
	aAdd( aBody, { "", "000047", "01619", "FORMOSA (TAIWAN)"					, "161", "3522" 	, "TW", "TW"  }  )
	aAdd( aBody, { "", "000076", "02593", "FEROE, ILHAS"							, "259", "9928" 	, "FO", "FO" 	}  )
	aAdd( aBody, { "", "000077", ""		, "FEZZAN"									, "263", ""		, ""  , ""		}  )
	aAdd( aBody, { "", "000078", "02674", "FILIPINAS"							, "267", "3417" 	, "PH", "PH"  }  )
	aAdd( aBody, { "", "000079", "02712", "FINLANDIA"							, "271", "3476" 	, "FI", "FI"  }  )
	aAdd( aBody, { "", "000080", "02755", "FRANCA"								, "275", "3646" 	, "FR", "FR"  }  )
	aAdd( aBody, { "", "000244", "08702", "FIJI"									, "870", "3360" 	, "FJ", "FJ"  }  )
	aAdd( aBody, { "", "000081", "02810", "GABAO" 								, "281", "3697" 	, "GA", "GA"  }  )
	aAdd( aBody, { "", "000082", "02852", "GAMBIA"								, "285", "3743" 	, "GM", "GM"  }  )
	aAdd( aBody, { "", "000083", "02895", "GANA"  								, "289", "3808" 	, "GH", "GH"  }  )
	aAdd( aBody, { "", "000084", "02917", "GEORGIA, REPUBLICA DA"				, "291", "3859" 	, "GE", "GE"  }  )
	aAdd( aBody, { "", "000085", "02933", "GIBRALTAR"							, "293", "9929" 	, "GI", "GI"  }  )
	aAdd( aBody, { "", "000086", "02976", "GRANADA"								, "297", "3905" 	, "GD", "GD"  }  )
	aAdd( aBody, { "", "000087", "03018", "GRECIA"								, "301", "3964" 	, "GR", "GR"  }  )
	aAdd( aBody, { "", "000088", "03050", "GROENLANDIA" 							, "305", "9930" 	, "GL", "GL"  }  )
	aAdd( aBody, { "", "000089", "03093", "GUADALUPE"							, "309", "9931" 	, "GP", "GP"  }  )
	aAdd( aBody, { "", "000090", "03131", "GUAM"									, "313", "9932" 	, "GU", "GU"  }  )
	aAdd( aBody, { "", "000091", "03174", "GUATEMALA"							, "317", "4014" 	, "GT", "GT"  }  )
	aAdd( aBody, { "", "000040", "01504", "GUERNSEY, ILHA DO CANAL (INCLUI ALDERNEY E SARK)", "150", "9933" , "GG", "GG"  }  )
	aAdd( aBody, { "", "000096", "03379", "GUIANA"								, "337", "4065" 	, "GY", "GY"  }  )
	aAdd( aBody, { "", "000092", "03255", "GUIANA FRANCESA" 					, "325", "9934" 	, "GF", "GF"  }  )
	aAdd( aBody, { "", "000093", "03298", "GUINE"									, "329", "4138" 	, "GN", "GN"  }  )
	aAdd( aBody, { "", "000095", "03344", "GUINE-BISSAU"							, "334", "4189" 	, "GW", "GW"  }  )
	aAdd( aBody, { "", "000094", "03310", "GUINE-EQUATORIAL"					, "331", "4235" 	, "GQ", "GQ"  }  )
	aAdd( aBody, { "", "000097", "03417", "HAITI"									, "341", "4294" 	, "HT", "HT"  }  )
	aAdd( aBody, { "", "000098", "03450", "HONDURAS"								, "345", "4391" 	, "HN", "HN"  }  )
	aAdd( aBody, { "", "000099", "03514", "HONG KONG"							, "351", "4405" 	, "HK", "HK"  }  )
	aAdd( aBody, { "", "000100", "03557", "HUNGRIA, REPUBLICA DA"				, "355", "4456" 	, "HU", "HU"  }  )
	aAdd( aBody, { "", "000101", "03573", "IEMEN"									, "357", "4502" 	, "YE", "YE"  }  )
	aAdd( aBody, { "", "000051", "01732", "ILHAS COMORES"						, "173", "4626" 	, "KM", "KM"  }  )
	aAdd( aBody, { "", "000135", "04618", "ILHAS MALDIVAS"						, "461", "4677" 	, "MV", "MV"  }  )
	aAdd( aBody, { "", "000192", "06777", "ILHAS SALOMAO"						, "677", "4723" 	, "SB", "SB"  }  )
	aAdd( aBody, { "", "000103", "03611", "INDIA"									, "361", "4782" 	, "IN", "IN"  }  )
	aAdd( aBody, { "", "000104", "03654", "INDONESIA"							, "365", "4839" 	, "ID", "ID"  }  )
	aAdd( aBody, { "", "000105", "06289", "INGLATERRA"							, "367", ""		, "UK", "UK"  }  )
	aAdd( aBody, { "", "000107", "03727", "IRA, REPUBLICA ISLAMICA DO"			, "372", "4952" 	, "IR", "IR"  }  )
	aAdd( aBody, { "", "000106", "03697", "IRAQUE"								, "369", "5002" 	, "IQ", "IQ"  }  )
	aAdd( aBody, { "", "000108", "03751", "IRLANDA"								, "375", "5053" 	, "IE", "IE"  }  )
	aAdd( aBody, { "", "000109", "03794", "ISLANDIA"								, "379", "5177" 	, "IS", "IS"  }  )
	aAdd( aBody, { "", "000110", "03832", "ISRAEL"								, "383", "5223" 	, "IL", "IL"  }  )
	aAdd( aBody, { "", "000111", "03867", "ITALIA"								, "386", "5282" 	, "IT", "IT"  }  )
	aAdd( aBody, { "", "000112", ""		, "IUGOSLAVIA, REP.FED.DA"				, "388", "5339" 	, "YU", "YU"  }  )
	aAdd( aBody, { "", "000113", "03913", "JAMAICA"								, "391", "5398" 	, "JM", "JM"  }  )
	aAdd( aBody, { "", "000115", "03999", "JAPAO"									, "399", "5452" 	, "JP", "JP"  }  )
	aAdd( aBody, { "", "000041", "01508", "JERSEY, ILHA DO CANAL"				, "150", "9935"	, "JE", "JE"  }  )
	aAdd( aBody, { "", "000114", "03964", "JOHNSTON, ILHAS"						, "396", "9936" 	, ""  , ""		}  )
	aAdd( aBody, { "", "000116", "04030", "JORDANIA"								, "403", "5509" 	, "JO", "JO"  }  )
	aAdd( aBody, { "", "000117", "04111", "KIRIBATI"								, "411", "5568" 	, "KI", "KI"  }  )
	aAdd( aBody, { "", "000254", ""		, "KUWAIT"									, ""   , "5614" 	, "KW", "KW"  }  )
	aAdd( aBody, { "", "000118", "04200", "LAOS, REP.POP.DEMOCR.DO"			, "420", "5665" 	, "LA", "LA"  }  )
	aAdd( aBody, { "", "000120", "04235", "LEBUAN,ILHAS"							, "423", "9937" 	, ""  , ""		}  )
	aAdd( aBody, { "", "000121", "04260", "LESOTO"								, "426", "5738" 	, "LS", "LS"  }  )
	aAdd( aBody, { "", "000122", "04278", "LETONIA, REPUBLICA DA"				, "427", "5789" 	, "LV", "LV"  }  )
	aAdd( aBody, { "", "000123", "04316", "LIBANO"								, "431", "5835" 	, "LB", "LB"  }  )
	aAdd( aBody, { "", "000124", "04340", "LIBERIA"								, "434", "5894" 	, "LR", "LR"  }  )
	aAdd( aBody, { "", "000125", "04383", "LIBIA"									, "438", "5940" 	, "LY", "LY"  }  )
	aAdd( aBody, { "", "000126", "04405", "LIECHTENSTEIN"						, "440", "5991" 	, "LI", "LI"  }  )
	aAdd( aBody, { "", "000127", "04421", "LITUANIA, REPUBLICA DA"				, "442", "6041" 	, "LT", "LT"  }  )
	aAdd( aBody, { "", "000128", "04456", "LUXEMBURGO"							, "445", "6106" 	, "LU", "LU"  }  )
	aAdd( aBody, { "", "000129", "04472", "MACAU"									, "447", "9938" 	, "MO", "MO"  }  )
	aAdd( aBody, { "", "000130", "04499", "MACEDONIA, ANT.REP.IUGOSLAVA"		, "449", "9939" 	, "MK", "MK"  }  )
	aAdd( aBody, { "", "000131", "04502", "MADAGASCAR"							, "450", "6157" 	, "MG", "MG"  }  )
	aAdd( aBody, { "", "000132", "04525", "MADEIRA, ILHA DA"					, "452", "" 		, ""  , ""  	}  )
	aAdd( aBody, { "", "000133", "04553", "MALASIA"								, "455", "6211" 	, "MY", "MY"  }  )
	aAdd( aBody, { "", "000134", "04588", "MALAVI"								, "458", "6270" 	, "MW", "MW"  }  )
	aAdd( aBody, { "", "000136", "04642", "MALI"									, "464", "6327" 	, "ML", "ML"  }  )
	aAdd( aBody, { "", "000137", "04677", "MALTA"									, "467", "6386" 	, "MT", "MT"  }  )
	aAdd( aBody, { "", "000102", "03595", "MAN, ILHA DE"							, "359", "9940" 	, "IM", "IM"  }  )
	aAdd( aBody, { "", "000138", "04723", "MARIANAS DO NORTE"					, "472", "9941" 	, "MP", "MP"  }  )
	aAdd( aBody, { "", "000139", "04740", "MARROCOS"								, "474", "6432" 	, "MA", "MA"  }  )
	aAdd( aBody, { "", "000140", "04766", "MARSHALL,ILHAS"						, "476", "9942" 	, "MH", "MH"  }  )
	aAdd( aBody, { "", "000141", "04774", "MARTINICA"							, "477", "9943" 	, "MQ", "MQ"  }  )
	aAdd( aBody, { "", "000142", "04855", "MAURICIO"								, "485", "6483" 	, "MU", "MU"  }  )
	aAdd( aBody, { "", "000143", "04880", "MAURITANIA"							, "488", "6548" 	, "MR", "MR"  }  )
	aAdd( aBody, { "", "000145", "04936", "MEXICO"								, "493", "6599" 	, "MX", "MX"  }  )
	aAdd( aBody, { "", "000027", "00930", "MIANMAR (BIRMANIA)"					, "093", "9944" 	, "MM", "MM"  }  )
	aAdd( aBody, { "", "000150", "04995", "MICRONESIA"							, "499", "9945" 	, "FM", "FM"  }  )
	aAdd( aBody, { "", "000144", "04901", "MIDWAY, ILHAS"						, "490", "9946" 	, ""  , ""  	}  )
	aAdd( aBody, { "", "000152", "05053", "MOCAMBIQUE"							, "505", "6645" 	, "MZ", "MZ"  }  )
	aAdd( aBody, { "", "000146", "04944", "MOLDAVIA, REPUBLICA DA"				, "494", "6718" 	, "MD", "MD"  }  )
	aAdd( aBody, { "", "000147", "04952", "MONACO"								, "495", "6769" 	, "MC", "MC"  }  )
	aAdd( aBody, { "", "000148", "04979", "MONGOLIA"								, "497", "6815" 	, "MN", "MN"  }  )
	aAdd( aBody, { "", "000149", "04985", "MONTENEGRO"							, "498", ""		, "ME", "ME"  }  )
	aAdd( aBody, { "", "000151", "05010", "MONTSERRAT,ILHAS"					, "501", "9947" 	, "MS", "MS"  }  )
	aAdd( aBody, { "", "000153", "05070", "NAMIBIA"								, "507", "9948" 	, "NA", "NA"  }  )
	aAdd( aBody, { "", "000154", "05088", "NAURU"									, "508", "6874" 	, "NR", "NR"  }  )
	aAdd( aBody, { "", "000156", "05177", "NEPAL"									, "517", "6920" 	, "NP", "NP"  }  )
	aAdd( aBody, { "", "000157", "05215", "NICARAGUA"							, "521", "6971" 	, "NI", "NI"  }  )
	aAdd( aBody, { "", "000158", "05258", "NIGER"									, "525", "7048" 	, "NE", "NE"  }  )
	aAdd( aBody, { "", "000159", "05282", "NIGERIA"								, "528", "7099"	, "NG", "NG"  }  )
	aAdd( aBody, { "", "000160", "05312", "NIUE,ILHA"							, "531", "9949" 	, "NU", "NU"  }  )
	aAdd( aBody, { "", "000161", "05355", "NORFOLK,ILHA"							, "535", "9950" 	, "NF", "NF"  }  )
	aAdd( aBody, { "", "000162", "05380", "NORUEGA"								, "538", "7145" 	, "NO", "NO"  }  )
	aAdd( aBody, { "", "000163", "05428", "NOVA CALEDONIA"						, "542", "9951" 	, "NC", "NC"  }  )
	aAdd( aBody, { "", "000165", "05487", "NOVA ZELANDIA"						, "548", "7218" 	, "NZ", "NZ"  }  )
	aAdd( aBody, { "", "000167", "05568", "OMA"									, "556", "7269" 	, "OM", "OM"  }  )
	aAdd( aBody, { "", "000250", ""		, "ORGANIZACOES INTERNACIONAIS"			, "997", ""		, ""  , ""		}  )
	aAdd( aBody, { "", "000168", ""		, "PACIFICO, ILHAS DO (ADMINIST. DOS EUA)"	, "563"	, ""  , ""	, ""  }  )
	aAdd( aBody, { "", "000169", "05665", "PACIFICO, ILHAS DO (POSSESSAO DOS EUA)"	, "566"	, "9978" , ""	, ""  }  )
	aAdd( aBody, { "", "000170", "05738", "PAISES BAIXOS (HOLANDA)"			, "573", "9952" 	, "NL", "NL"  }  )
	aAdd( aBody, { "", "000171", "05754", "PALAU"									, "575", "9953" 	, "PW", "PW"  }  )
	aAdd( aBody, { "", "000173", "05800", "PANAMA"								, "580", "7374" 	, "PA", "PA"  }  )
	aAdd( aBody, { "", "000164", "05452", "PAPUA NOVA GUINE"					, "545", "7420" 	, "PG", "PG"  }  )
	aAdd( aBody, { "", "000172", "05762", "PAQUISTAO"							, "576", "7471" 	, "PK", "PK"  }  )
	aAdd( aBody, { "", "000174", "05860", "PARAGUAI"								, "586", "7544" 	, "PY", "PY"  }  )
	aAdd( aBody, { "", "000175", "05894", "PERU"									, "589", "7595" 	, "PE", "PE"  }  )
	aAdd( aBody, { "", "000176", "05932", "PITCAIRN,ILHA"						, "593", "9955" 	, "PN", "PN"  }  )
	aAdd( aBody, { "", "000177", "05991", "POLINESIA FRANCESA"					, "599", "9956" 	, "PF", "PF"  }  )
	aAdd( aBody, { "", "000178", "06033", "POLONIA, REPUBLICA DA"				, "603", "7641"	, "PL", "PL"  }  )
	aAdd( aBody, { "", "000180", "06114", "PORTO RICO"							, "611", "7650" 	, "PR", "PR"  }  )
	aAdd( aBody, { "", "000179", "06076", "PORTUGAL"								, "607", "7706" 	, "PT", "PT"  }  )
	aAdd( aBody, { "", "000186", ""		, "PROVISAO DE NAVIOS E AERONAVES"		, "990", "" 		, ""  , ""	    }  )
	aAdd( aBody, { "", "000181", "06238", "QUENIA"								, "623", "7811" 	, "KE", "KE"  }  )
	aAdd( aBody, { "", "000182", "06254", "QUIRGUIZ, REPUBLICA"					, "625", "7870" 	, "KG", "KG"  }  )
	aAdd( aBody, { "", "000255", ""		, "QATAR"									, ""   , "7757" 	, "QA", "QA"  }  )
	aAdd( aBody, { "", "000183", "06289", "REINO UNIDO"							, "628", "7986" 	, "GB", "GB"  }  )
	aAdd( aBody, { "", "000184", "06408", "REPUBLICA CENTRO-AFRICANA"			, "640", "8044" 	, "CF", "CF"  }  )
	aAdd( aBody, { "", "000185", "06475", "REPUBLICA DOMINICANA"				, "647", "8095" 	, "DO", "DO"  }  )
	aAdd( aBody, { "", "000187", "06602", "REUNIAO, ILHA"						, "660", "9957" 	, "RE", "RE"  }  )
	aAdd( aBody, { "", "000189", "06700", "ROMENIA"								, "670", "8192" 	, "RO", "RO"  }  )
	aAdd( aBody, { "", "000190", "06750", "RUANDA"								, "675", "8230" 	, "RW", "RW"  }  )
	aAdd( aBody, { "", "000191", "06769", "RUSSIA, FEDERACAO DA"				, "676", "8273" 	, "RU", "RU"  }  )
	aAdd( aBody, { "", "000194", "06858", "SAARA OCIDENTAL"						, "685", "9958" 	, "EH", "EH"  }  )
	aAdd( aBody, { "", "000193", "06781", "SAINT KITTS E NEVIS"					, "678", "9959" 	, "KN", "KN"  }  )
	aAdd( aBody, { "", "000197", "06912", "SAMOA AMERICANA"						, "691", "9961" 	, "AS", "AS"  }  )
	aAdd( aBody, { "", "000196", "06904", "SAMOA"									, "690", ""		, "WS", "WS"  }  )
	aAdd( aBody, { "", "000199", "06971", "SAN MARINO"							, "697", "8370" 	, "SM", "SM"  }  )
	aAdd( aBody, { "", "000202", "07102", "SANTA HELENA"							, "710", "9962" 	, "SH", "SH"  }  )
	aAdd( aBody, { "", "000203", "07153", "SANTA LUCIA"							, "715", "8419" 	, "LC", "LC"  }  )
	aAdd( aBody, { "", "000198", "06955", "SAO CRISTOVAO E NEVES,ILHAS"		, "695", "9963" 	, "KN", "KN"  }  )
	aAdd( aBody, { "", "000200", "07005", "SAO PEDRO E MIQUELON"				, "700", "9964" 	, "PM", "PM"  }  )
	aAdd( aBody, { "", "000201", "07056", "SAO VICENTE E GRANADINAS"			, "705", "9965" 	, "VC", "VC"  }  )
	aAdd( aBody, { "", "000256", ""		,  "SAO TOME E PRINCIPE"					, ""   , "8451" 	, "ST", "ST"  }  )
	aAdd( aBody, { "", "000204", "07285", "SENEGAL"								, "728", "8508" 	, "SN", "SN"  }  )
	aAdd( aBody, { "", "000206", "07358", "SERRA LEOA"							, "735", "8540" 	, "SL", "SL"  }  )
	aAdd( aBody, { "", "000207", "07370", "SERVIA"								, "737", ""	  	, "RS", "RS"  }  )
	aAdd( aBody, { "", "000205", "07315", "SEYCHELLES"							, "731", "8583" 	, "SC", "SC"  }  )
	aAdd( aBody, { "", "000209", "07447", "SIRIA, REPUBLICA ARABE DA"			, "744", "8672" 	, "SY", "SY"  }  )
	aAdd( aBody, { "", "000210", "07480", "SOMALIA"								, "748", "8710" 	, "SO", "SO"  }  )
	aAdd( aBody, { "", "000211", "07501", "SRI LANKA"							, "750", "8753" 	, "LK", "LK"  }  )
	aAdd( aBody, { "", "000212", "07544", "SUAZILANDIA"							, "754", "8818" 	, "SZ", "SZ"  }  )
	aAdd( aBody, { "", "000214", "07595", "SUDAO"									, "759", "8850" 	, "SD", "SD"  }  )
	aAdd( aBody, { "", "000215", "07641", "SUECIA"								, "764", "8893" 	, "SE", "SE"  }  )
	aAdd( aBody, { "", "000216", "07676", "SUICA"									, "767", "8931" 	, "CH", "CH"  }  )
	aAdd( aBody, { "", "000217", "07706", "SURINAME"								, "770", "8982" 	, "SR", "SR"  }  )
	aAdd( aBody, { "", "000218", "07722", "TADJIQUISTAO, REPUBLICA DO"			, "772", "9024" 	, "TJ", "TJ"  }  )
	aAdd( aBody, { "", "000219", "07765", "TAILANDIA"							, "776", "9067" 	, "TH", "TH"  }  )
	aAdd( aBody, { "", "000220", "07803", "TANZANIA, REP.UNIDA DA"				, "780", "9105" 	, "TZ", "TZ"  }  )
	aAdd( aBody, { "", "000224", "07919", "TCHECA, REPUBLICA"					, "791", "9966" 	, "CZ", "CZ"  }  )
	aAdd( aBody, { "", "000221", "07820", "TERRITORIO BRIT.OC.INDICO"			, "782", "9967"	, "IO", "IO"  }  )
	aAdd( aBody, { "", "000225", "07951", "TIMOR LESTE"							, "795", "9968" 	, "TP", "TP"  }  )
	aAdd( aBody, { "", "000226", "08001", "TOGO"									, "800", "9199" 	, "TG", "TG"  }  )
	aAdd( aBody, { "", "000228", "08109", "TONGA"									, "810", "9237" 	, "TO", "TO"  }  )
	aAdd( aBody, { "", "000227", "08052", "TOQUELAU,ILHAS"						, "805", "9969" 	, "TK", "TK"  }  )
	aAdd( aBody, { "", "000229", "08150", "TRINIDAD E TOBAGO"					, "815", "9288" 	, "TT", "TT"  }  )
	aAdd( aBody, { "", "000230", "08206", "TUNISIA"								, "820", "9334" 	, "TN", "TN"  }  )
	aAdd( aBody, { "", "000231", "08230", "TURCAS E CAICOS,ILHAS"				, "823", "9979" 	, "TC", "TC"  }  )
	aAdd( aBody, { "", "000232", "08249", "TURCOMENISTAO, REPUBLICA DO"		, "824", "9970" 	, "TM", "TM"  }  )
	aAdd( aBody, { "", "000233", "08273", "TURQUIA"								, "827", "9415" 	, "TR", "TR"  }  )
	aAdd( aBody, { "", "000234", "08281", "TUVALU"								, "828", "9971" 	, "TV", "TV"  }  )
	aAdd( aBody, { "", "000235", "08311", "UCRANIA"								, "831", "9466" 	, "UA", "UA"  }  )
	aAdd( aBody, { "", "000236", "08338", "UGANDA"								, "833", "9504" 	, "UG", "UG"  }  )
	aAdd( aBody, { "", "000237", "08451", "URUGUAI"								, "845", "9687" 	, "UY", "UY"  }  )
	aAdd( aBody, { "", "000238", "08478", "UZBEQUISTAO, REPUBLICA DO"			, "847", "9725" 	, "UZ", "UZ"  }  )
	aAdd( aBody, { "", "000166", "05517", "VANUATU"								, "551", "9972" 	, "VU", "VU"  }  )
	aAdd( aBody, { "", "000239", "08486", "VATICANO, EST.DA CIDADE DO"			, "848", "9776" 	, "VA", "VA"  }  )
	aAdd( aBody, { "", "000240", "08508", "VENEZUELA"							, "850", "9814" 	, "VE", "VE"  }  )
	aAdd( aBody, { "", "000241", "08583", "VIETNA"								, "858", "9857" 	, "VN", "VN"  }  )
	aAdd( aBody, { "", "000242", "08630", "VIRGENS,ILHAS (BRITANICAS)"			, "863", "9973" 	, "VN", "VN"  }  )
	aAdd( aBody, { "", "000243", "08664", "VIRGENS,ILHAS (E.U.A.)"				, "866", "9974" 	, "VI", "VI"  }  )
	aAdd( aBody, { "", "000245", "08737", "WAKE, ILHA"							, "873", "9975" 	, "UM", "UM"  }  )
	aAdd( aBody, { "", "000246", "08753", "WALLIS E FUTUNA, ILHAS"				, "875", "9980" 	, "WF", "WF"  }  )
	aAdd( aBody, { "", "000248", "08907", "ZAMBIA"								, "890", "9954" 	, "ZM", "ZM"  }  )
	aAdd( aBody, { "", "000188", "06653", "ZIMBABUE"								, "665", "9976" 	, "ZW", "ZW"  }  )
	aAdd( aBody, { "", "000256", "8958"	, "ZONA DO CANAL DO PANAMÁ"			, ""   , "9977" 	, "PA", "PA"  }  )		
	

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )