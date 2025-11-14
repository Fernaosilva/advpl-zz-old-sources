#Include "PROTHEUS.CH"
#Include "FINXLOAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FINLOAD  ºAutor  ³Totvs               º Data ³  01/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função de carregamento das configuracoes módulo FIN        º±±
±±º          ³ executada na primeira vez que o usuário entra no módulo    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Financeiro - Localidades                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINLoad()

Local lRet	:= .T.

MsgRun(OemToAnsi(STR0001),OemToAnsi(STR0002),{|| FINTabelas()}) // "Carregando as configurações do Módulo Financeiro" ## "Aguarde"

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINTabelasºAutor  ³Francisco Junior    º Data ³  01/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o carregamento das tabelas auxiliares CTB           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINTabelas()
Local aArea := GetArea()

// Ajuste pontual do em função de problemas na ferramenta ATUSX
// Deverá ser removido deste ponto após normalizacao da ferramenta
//FINAtuSX6()
If ChkFile("FR0")
	FINAtuFR0()
EndIf

//Geracao de dados para contemplar os requisitos da release 11.5
FinAtuSX()
         
If cPaisLoc $ "ARG|COS" .and. AliasInDic("FJS")
	FinaAtuFJS()
EndIf

If cPaisLoc == "BRA"
	//Configurações CNAB
	FinaAtuSEB()
	FinaAtuSEJ()
	
	//Popula as tabelas referentes às situações do documento hábil (SIAFI)
	If FindFunction("LoadSIAFI")	
		LoadSIAFI()
	Endif
EndIf

RestArea(aArea)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINAtuFr0 ³ Autor ³ --------------------- ³ Data ³ 01/05/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do FRO                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAFIN                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINAtuFR0()
Local cChave	:= ""
Local cFilFR0	:= ""
Local nI		:= 0
Local nX		:= 0
Local nInicio	:= 0
Local nFim		:= 0
Local nLenChv	:= 0
Local nLenTab	:= 0
Local aAreaAtu	:= GetArea()
Local aFR0		:= {}
Local aAreaFR0	:= {} 

If cPaisLoc == "PER"
	// Criação da tabela de tipos de documentos de despesa
	AAdd(aFR0,{"000","PE1","","Medios de pagos","Medios de pagos","Medios de pagos","Medios de pagos","Medios de pagos","Medios de pagos"} ) //"Tipos de pagamentos
	AAdd(aFR0,{"PE1","CC","006","tarjeta de crédito","tarjeta de crédito","tarjeta de crédito","tarjeta de crédito","tarjeta de crédito"} )  // tarjeta de crédito
	AAdd(aFR0,{"PE1","CD","005","tarjeta de débito","tarjeta de débito","tarjeta de débito","tarjeta de débito","tarjeta de débito"} )   // tarjeta de débito
	AAdd(aFR0,{"PE1","CH","007","cheques no negociables","cheques no negociables","cheques no negociables","cheques no negociables","cheques no negociables"} )  //cheques con la cláusula de "no negociable",
	AAdd(aFR0,{"PE1","EF","001", "depósito en cuenta", "depósito en cuenta", "depósito en cuenta", "depósito en cuenta", "depósito en cuenta" } )  	 //depósito en cuenta
	AAdd(aFR0,{"PE1","TF","003", "transferencia de fondos", "transferencia de fondos", "transferencia de fondos", "transferencia de fondos", "transferencia de fondos"})  //transferencia de fondos
	
	// convenio para evitar a dupla tributacao
	AAdd(aFR0,{"000","PE2","","Convenios para evitar la doble tributación","Convenios para evitar la doble tributación","Convenios para evitar la doble tributación","Convenios para evitar la doble tributación","Convenios para evitar la doble tributación","Convenios para evitar la doble tributación"} ) //"Tipos de pagamentos
	AAdd(aFR0,{"PE2","0","","Ninguno","Ninguno","Ninguno","Ninguno","Ninguno"})
	AAdd(aFR0,{"PE2","1","","Canada","Canada","Canada","Canada","Canada"})
	AAdd(aFR0,{"PE2","2","","Chile","Chile","Chile","Chile","Chile"})
	AAdd(aFR0,{"PE2","3","","CAN","CAN","CAN","CAN","CAN"})
	AAdd(aFR0,{"PE2","4","","Brasil","Brasil","Brasil","Brasil","Brasil"})
	
	//Codigos de nacionalidade - paises
	AAdd(aFR0,{"000","PE3","","Nacionalidad","Nacionalidad","Nacionalidad","Nacionalidad","Nacionalidad"} )
	AAdd(aFR0,{"PE3","9001","","BOUVET ISLAND"})
	nInicio := Len(aFR0)
	AAdd(aFR0,{"PE3","9002","","COTE D IVOIRE"})
	AAdd(aFR0,{"PE3","9003","","FALKLAND ISLANDS (MALVINAS)"})
	AAdd(aFR0,{"PE3","9004","","FRANCE, METROPOLITAN"})
	AAdd(aFR0,{"PE3","9005","","FRENCH SOUTHERN TERRITORIES"})
	AAdd(aFR0,{"PE3","9006","","HEARD AND MC DONALD ISLANDS"})
	AAdd(aFR0,{"PE3","9007","","MAYOTTE"})
	AAdd(aFR0,{"PE3","9008","","SOUTH GEORGIA AND THE SOUTH SANDWICH ISLANDS"})
	AAdd(aFR0,{"PE3","9009","","SVALBARD AND JAN MAYEN ISLANDS"})
	AAdd(aFR0,{"PE3","9010","","UNITED STATES MINOR OUTLYING ISLANDS"})
	AAdd(aFR0,{"PE3","9011","","OTROS PAISES O LUGARES"})
	AAdd(aFR0,{"PE3","9013","","AFGANISTAN"})
	AAdd(aFR0,{"PE3","9017","","ALBANIA"})
	AAdd(aFR0,{"PE3","9019","","ALDERNEY"})
	AAdd(aFR0,{"PE3","9023","","ALEMANIA"})
	AAdd(aFR0,{"PE3","9026","","ARMENIA"})
	AAdd(aFR0,{"PE3","9027","","ARUBA"})
	AAdd(aFR0,{"PE3","9028","","ASCENCION"})
	AAdd(aFR0,{"PE3","9029","","BOSNIA-HERZEGOVINA"})
	AAdd(aFR0,{"PE3","9031","","BURKINA FASO"})
	AAdd(aFR0,{"PE3","9037","","ANDORRA"})
	AAdd(aFR0,{"PE3","9040","","ANGOLA"})
	AAdd(aFR0,{"PE3","9041","","ANGUILLA"})
	AAdd(aFR0,{"PE3","9043","","ANTIGUA Y BARBUDA"})
	AAdd(aFR0,{"PE3","9047","","ANTILLAS HOLANDESAS"})
	AAdd(aFR0,{"PE3","9053","","ARABIA SAUDITA"})
	AAdd(aFR0,{"PE3","9059","","ARGELIA"})
	AAdd(aFR0,{"PE3","9063","","ARGENTINA"})
	AAdd(aFR0,{"PE3","9069","","AUSTRALIA"})
	AAdd(aFR0,{"PE3","9072","","AUSTRIA"})
	AAdd(aFR0,{"PE3","9074","","AZERBAIJÁN"})
	AAdd(aFR0,{"PE3","9077","","BAHAMAS"})
	AAdd(aFR0,{"PE3","9080","","BAHREIN"})
	AAdd(aFR0,{"PE3","9081","","BANGLADESH"})
	AAdd(aFR0,{"PE3","9083","","BARBADOS"})
	AAdd(aFR0,{"PE3","9087","","BÉLGICA"})
	AAdd(aFR0,{"PE3","9088","","BELICE"})
	AAdd(aFR0,{"PE3","9090","","BERMUDAS"})
	AAdd(aFR0,{"PE3","9091","","BELARUS"})
	AAdd(aFR0,{"PE3","9093","","MYANMAR"})
	AAdd(aFR0,{"PE3","9097","","BOLIVIA"})
	AAdd(aFR0,{"PE3","9101","","BOTSWANA"})
	AAdd(aFR0,{"PE3","9105","","BRASIL"})
	AAdd(aFR0,{"PE3","9108","","BRUNEI DARUSSALAM"})
	AAdd(aFR0,{"PE3","9111","","BULGARIA"})
	AAdd(aFR0,{"PE3","9115","","BURUNDI"})
	AAdd(aFR0,{"PE3","9119","","BUTÁN"})
	AAdd(aFR0,{"PE3","9127","","CABO VERDE"})
	AAdd(aFR0,{"PE3","9137","","CAIMÁN, ISLAS"})
	AAdd(aFR0,{"PE3","9141","","CAMBOYA"})
	AAdd(aFR0,{"PE3","9145","","CAMERÚN, REPUBLICA UNIDA DEL"})
	AAdd(aFR0,{"PE3","9147","","CAMPIONE D TALIA"})
	AAdd(aFR0,{"PE3","9149","","CANADÁ"})
	AAdd(aFR0,{"PE3","9155","","CANAL (NORMANDAS), ISLAS"})
	AAdd(aFR0,{"PE3","9157","","CANTÓN Y ENDERBURRY"})
	AAdd(aFR0,{"PE3","9159","","SANTA SEDE"})
	AAdd(aFR0,{"PE3","9165","","COCOS (KEELING),ISLAS"})
	AAdd(aFR0,{"PE3","9169","","COLOMBIA"})
	AAdd(aFR0,{"PE3","9173","","COMORAS"})
	AAdd(aFR0,{"PE3","9177","","CONGO"})
	AAdd(aFR0,{"PE3","9183","","COOK, ISLAS"})
	AAdd(aFR0,{"PE3","9187","","COREA (NORTE), REPUBLICA POPULAR DEMOCRATICA DE"})
	AAdd(aFR0,{"PE3","9190","","COREA (SUR), REPUBLICA DE"})
	AAdd(aFR0,{"PE3","9193","","COSTA DE MARFIL"})
	AAdd(aFR0,{"PE3","9196","","COSTA RICA"})
	AAdd(aFR0,{"PE3","9198","","CROACIA"})
	AAdd(aFR0,{"PE3","9199","","CUBA"})
	AAdd(aFR0,{"PE3","9203","","CHAD"})
	AAdd(aFR0,{"PE3","9207","","CHECOSLOVAQUIA  "})
	AAdd(aFR0,{"PE3","9211","","CHILE   "})
	AAdd(aFR0,{"PE3","9215","","CHINA   "})
	AAdd(aFR0,{"PE3","9218","","TAIWAN (FORMOSA)        "})
	AAdd(aFR0,{"PE3","9221","","CHIPRE  "})
	AAdd(aFR0,{"PE3","9229","","BENIN   "})
	AAdd(aFR0,{"PE3","9232","","DINAMARCA       "})
	AAdd(aFR0,{"PE3","9235","","DOMINICA        "})
	AAdd(aFR0,{"PE3","9239","","ECUADOR "})
	AAdd(aFR0,{"PE3","9240","","EGIPTO  "})
	AAdd(aFR0,{"PE3","9242","","EL SALVADOR     "})
	AAdd(aFR0,{"PE3","9243","","ERITREA "})
	AAdd(aFR0,{"PE3","9244","","EMIRATOS ARABES UNIDOS  "})
	AAdd(aFR0,{"PE3","9245","","ESPAÑA  "})
	AAdd(aFR0,{"PE3","9246","","ESLOVAQUIA      "})
	AAdd(aFR0,{"PE3","9247","","ESLOVENIA       "})
	AAdd(aFR0,{"PE3","9249","","ESTADOS UNIDOS  "})
	AAdd(aFR0,{"PE3","9251","","ESTONIA "})
	AAdd(aFR0,{"PE3","9253","","ETIOPIA "})
	AAdd(aFR0,{"PE3","9259","","FEROE, ISLAS    "})
	AAdd(aFR0,{"PE3","9267","","FILIPINAS       "})
	AAdd(aFR0,{"PE3","9271","","FINLANDIA       "})
	AAdd(aFR0,{"PE3","9275","","FRANCIA "})
	AAdd(aFR0,{"PE3","9281","","GABON   "})
	AAdd(aFR0,{"PE3","9285","","GAMBIA  "})
	AAdd(aFR0,{"PE3","9286","","GAZA Y JERICO   "})
	AAdd(aFR0,{"PE3","9287","","GEORGIA "})
	AAdd(aFR0,{"PE3","9289","","GHANA   "})
	AAdd(aFR0,{"PE3","9293","","GIBRALTAR       "})
	AAdd(aFR0,{"PE3","9297","","GRANADA "})
	AAdd(aFR0,{"PE3","9301","","GRECIA  "})
	AAdd(aFR0,{"PE3","9305","","GROENLANDIA     "})
	AAdd(aFR0,{"PE3","9309","","GUADALUPE       "})
	AAdd(aFR0,{"PE3","9313","","GUAM    "})
	AAdd(aFR0,{"PE3","9317","","GUATEMALA       "})
	AAdd(aFR0,{"PE3","9325","","GUAYANA FRANCESA        "})
	AAdd(aFR0,{"PE3","9327","","GUERNSEY        "})
	AAdd(aFR0,{"PE3","9329","","GUINEA  "})
	AAdd(aFR0,{"PE3","9331","","GUINEA ECUATORIAL       "})
	AAdd(aFR0,{"PE3","9334","","GUINEA-BISSAU   "})
	AAdd(aFR0,{"PE3","9337","","GUYANA  "})
	AAdd(aFR0,{"PE3","9341","","HAITI   "})
	AAdd(aFR0,{"PE3","9345","","HONDURAS        "})
	AAdd(aFR0,{"PE3","9348","","HONDURAS BRITANICAS     "})
	AAdd(aFR0,{"PE3","9351","","HONG KONG       "})
	AAdd(aFR0,{"PE3","9355","","HUNGRIA "})
	AAdd(aFR0,{"PE3","9361","","INDIA   "})
	AAdd(aFR0,{"PE3","9365","","INDONESIA       "})
	AAdd(aFR0,{"PE3","9369","","IRAK    "})
	AAdd(aFR0,{"PE3","9372","","IRAN, REPUBLICA ISLAMICA DEL    "})
	AAdd(aFR0,{"PE3","9375","","IRLANDA (EIRE)  "})
	AAdd(aFR0,{"PE3","9377","","ISLA AZORES     "})
	AAdd(aFR0,{"PE3","9378","","ISLA DEL MAN    "})
	AAdd(aFR0,{"PE3","9379","","ISLANDIA        "})
	AAdd(aFR0,{"PE3","9380","","ISLAS CANARIAS  "})
	AAdd(aFR0,{"PE3","9381","","ISLAS DE CHRISTMAS      "})
	AAdd(aFR0,{"PE3","9382","","ISLAS QESHM     "})
	AAdd(aFR0,{"PE3","9383","","ISRAEL  "})
	AAdd(aFR0,{"PE3","9386","","ITALIA  "})
	AAdd(aFR0,{"PE3","9391","","JAMAICA "})
	AAdd(aFR0,{"PE3","9395","","JONSTON, ISLAS  "})
	AAdd(aFR0,{"PE3","9399","","JAPON   "})
	AAdd(aFR0,{"PE3","9401","","JERSEY  "})
	AAdd(aFR0,{"PE3","9403","","JORDANIA        "})
	AAdd(aFR0,{"PE3","9406","","KAZAJSTAN       "})
	AAdd(aFR0,{"PE3","9410","","KENIA   "})
	AAdd(aFR0,{"PE3","9411","","KIRIBATI   "})
	AAdd(aFR0,{"PE3","9412","","KIRGUIZISTAN    "})
	AAdd(aFR0,{"PE3","9413","","KUWAIT  "})
	AAdd(aFR0,{"PE3","9418","","LABUN   "})
	AAdd(aFR0,{"PE3","9420","","LAOS, REPUBLICA POPULAR DEMOCRATICA DE  "})
	AAdd(aFR0,{"PE3","9426","","LESOTHO "})
	AAdd(aFR0,{"PE3","9429","","LETONIA "})
	AAdd(aFR0,{"PE3","9431","","LIBANO  "})
	AAdd(aFR0,{"PE3","9434","","LIBERIA "})
	AAdd(aFR0,{"PE3","9438","","LIBIA   "})
	AAdd(aFR0,{"PE3","9440","","LIECHTENSTEIN   "})
	AAdd(aFR0,{"PE3","9443","","LITUANIA        "})
	AAdd(aFR0,{"PE3","9445","","LUXEMBURGO      "})
	AAdd(aFR0,{"PE3","9447","","MACAO   "})
	AAdd(aFR0,{"PE3","9448","","MACEDONIA       "})
	AAdd(aFR0,{"PE3","9450","","MADAGASCAR      "})
	AAdd(aFR0,{"PE3","9453","","MADEIRA "})
	AAdd(aFR0,{"PE3","9455","","MALAYSIA        "})
	AAdd(aFR0,{"PE3","9458","","MALAWI  "})
	AAdd(aFR0,{"PE3","9461","","MALDIVAS        "})
	AAdd(aFR0,{"PE3","9464","","MALI    "})
	AAdd(aFR0,{"PE3","9467","","MALTA   "})
	AAdd(aFR0,{"PE3","9469","","MARIANAS DEL NORTE, ISLAS       "})
	AAdd(aFR0,{"PE3","9472","","MARSHALL, ISLAS "})
	AAdd(aFR0,{"PE3","9474","","MARRUECOS       "})
	AAdd(aFR0,{"PE3","9477","","MARTINICA       "})
	AAdd(aFR0,{"PE3","9485","","MAURICIO        "})
	AAdd(aFR0,{"PE3","9488","","MAURITANIA      "})
	AAdd(aFR0,{"PE3","9493","","MEXICO  "})
	AAdd(aFR0,{"PE3","9494","","MICRONESIA, ESTADOS FEDERADOS DE        "})
	AAdd(aFR0,{"PE3","9495","","MIDWAY ISLAS    "})
	AAdd(aFR0,{"PE3","9496","","MOLDAVIA        "})
	AAdd(aFR0,{"PE3","9497","","MONGOLIA        "})
	AAdd(aFR0,{"PE3","9498","","MONACO  "})
	AAdd(aFR0,{"PE3","9501","","MONTSERRAT, ISLA        "})
	AAdd(aFR0,{"PE3","9505","","MOZAMBIQUE      "})
	AAdd(aFR0,{"PE3","9507","","NAMIBIA "})
	AAdd(aFR0,{"PE3","9508","","NAURU   "})
	AAdd(aFR0,{"PE3","9511","","NAVIDAD (CHRISTMAS), ISLA       "})
	AAdd(aFR0,{"PE3","9517","","NEPAL   "})
	AAdd(aFR0,{"PE3","9521","","NICARAGUA       "})
	AAdd(aFR0,{"PE3","9525","","NIGER   "})
	AAdd(aFR0,{"PE3","9528","","NIGERIA "})
	AAdd(aFR0,{"PE3","9531","","NIUE, ISLA      "})
	AAdd(aFR0,{"PE3","9535","","NORFOLK, ISLA   "})
	AAdd(aFR0,{"PE3","9538","","NORUEGA "})
	AAdd(aFR0,{"PE3","9542","","NUEVA CALEDONIA "})
	AAdd(aFR0,{"PE3","9545","","PAPUASIA NUEVA GUINEA   "})
	AAdd(aFR0,{"PE3","9548","","NUEVA ZELANDA   "})
	AAdd(aFR0,{"PE3","9551","","VANUATU "})
	AAdd(aFR0,{"PE3","9556","","OMAN    "})
	AAdd(aFR0,{"PE3","9566","","PACIFICO, ISLAS DEL     "})
	AAdd(aFR0,{"PE3","9573","","PAISES BAJOS    "})
	AAdd(aFR0,{"PE3","9576","","PAKISTAN        "})
	AAdd(aFR0,{"PE3","9578","","PALAU, ISLAS    "})
	AAdd(aFR0,{"PE3","9579","","TERRITORIO AUTONOMO DE PALESTINA.       "})
	AAdd(aFR0,{"PE3","9580","","PANAMA  "})
	AAdd(aFR0,{"PE3","9586","","PARAGUAY        "})
	AAdd(aFR0,{"PE3","9589","","PERÚ    "})
	AAdd(aFR0,{"PE3","9593","","PITCAIRN, ISLA  "})
	AAdd(aFR0,{"PE3","9599","","POLINESIA FRANCESA      "})
	AAdd(aFR0,{"PE3","9603","","POLONIA "})
	AAdd(aFR0,{"PE3","9607","","PORTUGAL        "})
	AAdd(aFR0,{"PE3","9611","","PUERTO RICO     "})
	AAdd(aFR0,{"PE3","9618","","QATAR   "})
	AAdd(aFR0,{"PE3","9628","","REINO UNIDO     "})
	AAdd(aFR0,{"PE3","9629","","ESCOCIA "})
	AAdd(aFR0,{"PE3","9633","","REPUBLICA ARABE UNIDA   "})
	AAdd(aFR0,{"PE3","9640","","REPUBLICA CENTROAFRICANA        "})
	AAdd(aFR0,{"PE3","9644","","REPUBLICA CHECA "})
	AAdd(aFR0,{"PE3","9645","","REPUBLICA DE SWAZILANDIA        "})
	AAdd(aFR0,{"PE3","9646","","REPUBLICA DE TUNEZ      "})
	AAdd(aFR0,{"PE3","9647","","REPUBLICA DOMINICANA    "})
	AAdd(aFR0,{"PE3","9660","","REUNION "})
	AAdd(aFR0,{"PE3","9665","","ZIMBABWE        "})
	AAdd(aFR0,{"PE3","9670","","RUMANIA "})
	AAdd(aFR0,{"PE3","9675","","RUANDA  "})
	AAdd(aFR0,{"PE3","9676","","RUSIA   "})
	AAdd(aFR0,{"PE3","9677","","SALOMON, ISLAS  "})
	AAdd(aFR0,{"PE3","9685","","SAHARA OCCIDENTAL       "})
	AAdd(aFR0,{"PE3","9687","","SAMOA OCCIDENTAL        "})
	AAdd(aFR0,{"PE3","9690","","SAMOA NORTEAMERICANA    "})
	AAdd(aFR0,{"PE3","9695","","SAN CRISTOBAL Y NIEVES  "})
	AAdd(aFR0,{"PE3","9697","","SAN MARINO      "})
	AAdd(aFR0,{"PE3","9700","","SAN PEDRO Y MIQUELON    "})
	AAdd(aFR0,{"PE3","9705","","SAN VICENTE Y LAS GRANADINAS    "})
	AAdd(aFR0,{"PE3","9710","","SANTA ELENA     "})
	AAdd(aFR0,{"PE3","9715","","SANTA LUCIA     "})
	AAdd(aFR0,{"PE3","9720","","SANTO TOME Y PRINCIPE   "})
	AAdd(aFR0,{"PE3","9728","","SENEGAL "})
	AAdd(aFR0,{"PE3","9731","","SEYCHELLES      "})
	AAdd(aFR0,{"PE3","9735","","SIERRA LEONA    "})
	AAdd(aFR0,{"PE3","9741","","SINGAPUR        "})
	AAdd(aFR0,{"PE3","9744","","SIRIA, REPUBLICA ARABE DE       "})
	AAdd(aFR0,{"PE3","9748","","SOMALIA "})
	AAdd(aFR0,{"PE3","9750","","SRI LANKA       "})
	AAdd(aFR0,{"PE3","9756","","SUDAFRICA, REPUBLICA DE "})
	AAdd(aFR0,{"PE3","9759","","SUDAN   "})
	AAdd(aFR0,{"PE3","9764","","SUECIA  "})
	AAdd(aFR0,{"PE3","9767","","SUIZA   "})
	AAdd(aFR0,{"PE3","9770","","SURINAM "})
	AAdd(aFR0,{"PE3","9773","","SAWSILANDIA     "})
	AAdd(aFR0,{"PE3","9774","","TADJIKISTAN     "})
	AAdd(aFR0,{"PE3","9776","","TAILANDIA       "})
	AAdd(aFR0,{"PE3","9780","","TANZANIA, REPUBLICA UNIDA DE    "})
	AAdd(aFR0,{"PE3","9783","","DJIBOUTI        "})
	AAdd(aFR0,{"PE3","9786","","TERRITORIO ANTARTICO BRITANICO  "})
	AAdd(aFR0,{"PE3","9787","","TERRITORIO BRITANICO DEL OCEANO INDICO  "})
	AAdd(aFR0,{"PE3","9788","","TIMOR DEL ESTE  "})
	AAdd(aFR0,{"PE3","9800","","TOGO    "})
	AAdd(aFR0,{"PE3","9805","","TOKELAU "})
	AAdd(aFR0,{"PE3","9810","","TONGA   "})
	AAdd(aFR0,{"PE3","9815","","TRINIDAD Y TOBAGO       "})
	AAdd(aFR0,{"PE3","9816","","TRISTAN DA CUNHA        "})
	AAdd(aFR0,{"PE3","9820","","TUNICIA "})
	AAdd(aFR0,{"PE3","9823","","TURCAS Y CAICOS, ISLAS  "})
	AAdd(aFR0,{"PE3","9825","","TURKMENISTAN    "})
	AAdd(aFR0,{"PE3","9827","","TURQUIA "})
	AAdd(aFR0,{"PE3","9828","","TUVALU  "})
	AAdd(aFR0,{"PE3","9830","","UCRANIA "})
	AAdd(aFR0,{"PE3","9833","","UGANDA  "})
	AAdd(aFR0,{"PE3","9840","","URSS    "})
	AAdd(aFR0,{"PE3","9845","","URUGUAY "})
	AAdd(aFR0,{"PE3","9847","","UZBEKISTAN      "})
	AAdd(aFR0,{"PE3","9850","","VENEZUELA       "})
	AAdd(aFR0,{"PE3","9855","","VIET NAM        "})
	AAdd(aFR0,{"PE3","9858","","VIETNAM (DEL NORTE)     "})
	AAdd(aFR0,{"PE3","9863","","VIRGENES, ISLAS (BRITANICAS)    "})
	AAdd(aFR0,{"PE3","9866","","VIRGENES, ISLAS (NORTEAMERICANAS)       "})
	AAdd(aFR0,{"PE3","9870","","FIJI    "})
	AAdd(aFR0,{"PE3","9873","","WAKE, ISLA      "})
	AAdd(aFR0,{"PE3","9875","","WALLIS Y FORTUNA, ISLAS "})
	AAdd(aFR0,{"PE3","9880","","YEMEN   "})
	AAdd(aFR0,{"PE3","9885","","YUGOSLAVIA      "})
	AAdd(aFR0,{"PE3","9888","","ZAIRE   "})
	AAdd(aFR0,{"PE3","9890","","ZAMBIA  "})
	AAdd(aFR0,{"PE3","9895","","ZONA DEL CANAL DE PANAMA        "})
	AAdd(aFR0,{"PE3","9896","","ZONA LIBRE OSTRAVA      "})
	AAdd(aFR0,{"PE3","9897","","ZONA NEUTRAL (PALESTINA)        "})
	nFim := Len(aFR0)
	For nI := nInicio To nFim
		cChave := AllTrim(aFR0[nI,4])
		For nX := 1 To 4
			Aadd(aFR0[nI],cChave)
		Next
	Next

	//	datas de venvimentos para titulos de impostos
	AAdd(aFR0,{"000","PE4","","Tabla de vencimientos para las obligaciones tributarias","Tabla de vencimientos para las obligaciones tributarias","Tabla de vencimientos para las obligaciones tributarias","Tabla de vencimientos para las obligaciones tributarias","Tabla de vencimientos para las obligaciones tributarias"} )	
	AAdd(aFR0,{"PE4"," "," "," "," "," "," "," "})
EndIf
        
If cPaisLoc == "EQU"
	// Código de Status de Pagamento
	AAdd(aFR0,{"000","EQ2","","Estatus de Pago","Estatus de Pago","Estatus de Pago","Estatus de Pago","Estatus de Pago"} ) 	//"Status de Pagamento"
	AAdd(aFR0,{"EQ2","01" ,"","En analise","En analise","En analise","En analise","En analise"})  							//"Em Análise"
	AAdd(aFR0,{"EQ2","02" ,"","Pago Aprobado","Pago Aprobado","Pago Aprobado","Pago Aprobado","Pago Aprobado"} )   			//"Pagamento Aprovado"
	AAdd(aFR0,{"EQ2","03" ,"","Rechazo Parcial","Rechazo Parcial","Rechazo Parcial","Rechazo Parcial","Rechazo Parcial"} )  //"Rejeição Parcial"
	AAdd(aFR0,{"EQ2","04" ,"","Rechazo Total","Rechazo Total","Rechazo Total","Rechazo Total","Rechazo Total" } )		  	//"Rejeição Total"
	// Motivos de Rejeição
	AAdd(aFR0,{"000","EQ3","","Motivos de Rechazo","Motivos de Rechazo","Motivos de Rechazo","Motivos de Rechazo","Motivos de Rechazo"} ) 	//"Motivos de Rejeição"
	AAdd(aFR0,{"EQ3","01" ,"","Tarjeta de credito o debito no existe","Tarjeta de credito o debito no existe","Tarjeta de credito o debito no existe","Tarjeta de credito o debito no existe","Tarjeta de credito o debito no existe"})		//"Cartão de credito ou debito não existe"
	AAdd(aFR0,{"EQ3","02" ,"","Tarjeta de credito o debito vencida","Tarjeta de credito o debito vencida","Tarjeta de credito o debito vencida","Tarjeta de credito o debito vencida","Tarjeta de credito o debito vencida"} )   			//"Cartao de credito vencido"
	AAdd(aFR0,{"EQ3","03" ,"","Tarjeta de credito o debito bloqueado","Tarjeta de credito o debito bloqueado","Tarjeta de credito o debito bloqueado","Tarjeta de credito o debito bloqueado","Tarjeta de credito o debito bloqueado"} )  	//"Cartão de credito ou debito bloqueado"
	AAdd(aFR0,{"EQ3","04" ,"","Sin limite de credito","Sin limite de credito","Sin limite de credito","Sin limite de credito","Sin limite de credito" } )		  	//"Sem limite de credito"
	AAdd(aFR0,{"EQ3","05" ,"","Otros","Otros","Otros","Otros","Otros"} ) //Outros
	// Meios de Pagamentos
	AAdd(aFR0,{"000","EQ4","","Medios de Pagos","Medios de Pagos","Medios de Pagos","Medios de Pagos","Medios de Pagos"} ) 	//"Meios de Pagamentos"
	AAdd(aFR0,{"EQ4","01" ,"","Cheque","Cheque","Cheque","Cheque","Cheque"})					//"Cheque"
	AAdd(aFR0,{"EQ4","02" ,"","Transferencia bancaria","Transferencia bancaria","Transferencia bancaria","Transferencia bancaria","Transferencia bancaria"})	//"Transferencia bancaria"
	AAdd(aFR0,{"EQ4","03" ,"","Acreditación","Acreditación","Acreditación","Acreditación","Acreditación"} )	//"Credito"
	AAdd(aFR0,{"EQ4","04" ,"","CBU-Cuenta Corriente","CBU-Cuenta Corriente","CBU-Cuenta Corriente","CBU-Cuenta Corriente","CBU-Cuenta Corriente" } )	//"CBU-Conta Corrente"
	// Estatus de Cheques 
	AAdd(aFR0,{"000","EQ5","","Estatus de Cheques","Estatus de Cheques","Estatus de Cheques","Estatus de Cheques","Estatus de Cheques"} ) 	//"Situação dos Cheques"
	AAdd(aFR0,{"EQ5","00" ,"","No usado","No usado","No usado","No usado","No usado"}) //"Não usado"
	AAdd(aFR0,{"EQ5","01" ,"","En cartera","En cartera","En cartera","En cartera","En cartera"}) //"Transferencia bancaria"
	AAdd(aFR0,{"EQ5","02" ,"","Asignado a un pago","Asignado a un pago","Asignado a un pago","Asignado a un pago","Asignado a un pago"} )	//"Pagamento Vinculado"
	AAdd(aFR0,{"EQ5","03" ,"","Emitido","Emitido","Emitido","Emitido","Emitido"} )	//"Emitido"
	AAdd(aFR0,{"EQ5","04" ,"","Dado de baja","Dado de baja","Dado de baja","Dado de baja","Dado de baja" } ) //"Liquidado"
	AAdd(aFR0,{"EQ5","05" ,"","Imnutilizado","Imnutilizado","Imnutilizado","Imnutilizado","Imnutilizado" } ) //"Anulado"
	AAdd(aFR0,{"EQ5","06" ,"","Reemplazado","Reemplazado","Reemplazado","Reemplazado","Reemplazado" } )	//"Substituido"
	AAdd(aFR0,{"EQ5","07" ,"","Rechazado","Rechazado","Rechazado","Rechazado","Rechazado" } )//"Devolvido"	
	// Tipos de Caja y Bancos
	AAdd(aFR0,{"000","EQ6","","Tipos de Caja y Bancos","Tipos de Caja y Bancos","Tipos de Caja y Bancos","Tipos de Caja y Bancos","Tipos de Caja y Bancos" }) //"Tipo de Caixa e Bancos"
	AAdd(aFR0,{"EQ6","01" ,"","Banco Cuenta Corriente","Banco Cuenta Corriente","Banco Cuenta Corriente","Banco Cuenta Corriente","Banco Cuenta Corriente" }) //"Banco Conta Corrente"
	AAdd(aFR0,{"EQ6","02" ,"","Banco Cuenta Ahorro","Banco Cuenta Ahorro","Banco Cuenta Ahorro","Banco Cuenta Ahorro","Banco Cuenta Ahorro"}) //"Banco Conta Poupança"
	AAdd(aFR0,{"EQ6","03" ,"","Fondo Fijo","Fondo Fijo","Fondo Fijo","Fondo Fijo","Fondo Fijo"} ) //"Fundo Fixo"
	AAdd(aFR0,{"EQ6","04" ,"","Caja Chica","Caja Chica","Caja Chica","Caja Chica","Caja Chica" } )	//"Caixinha"
EndIf

If cPaisLoc == "DOM"
	// Classificação das Operações Financeiras.
	AAdd(aFR0,{"000","RD1","","Clasificación Op. Financieras","Clasificación Op. Financieras","Clasificación Op. Financieras","Clasificación Op. Financieras","Clasificación Op. Financieras"} ) 
	AAdd(aFR0,{"RD1","01" ,"","Gastos Personal","Gastos Personal","Gastos Personal","Gastos Personal","Gastos Personal"})  							
	AAdd(aFR0,{"RD1","02" ,"","Gastos por Trabajos, Suministos y Servicios","Gastos por Trabajos, Suministos y Servicios","Gastos por Trabajos, Suministos y Servicios","Gastos por Trabajos, Suministos y Servicios","Gastos por Trabajos, Suministos y Servicios"} )
	AAdd(aFR0,{"RD1","03" ,"","Arrendamientos","Arrendamientos","Arrendamientos","Arrendamientos","Arrendamientos"} )  
	AAdd(aFR0,{"RD1","04" ,"","Gastos de Activos Fijos","Gastos de Activos Fijos","Gastos de Activos Fijos","Gastos de Activos Fijos","Gastos de Activos Fijos" } )		  	                                                                  
	AAdd(aFR0,{"RD1","05" ,"","Gastos de Representación","Gastos de Representación","Gastos de Representación","Gastos de Representación","Gastos de Representación" } )		  	
	AAdd(aFR0,{"RD1","06" ,"","Otras Deducciones Admitidas","Otras Deducciones Admitidas","Otras Deducciones Admitidas","Otras Deducciones Admitidas","Otras Deducciones Admitidas" } )		 
	AAdd(aFR0,{"RD1","07" ,"","Gastos Financieros","Gastos Financieros","Gastos Financieros","Gastos Financieros","Gastos Financieros" } )
	AAdd(aFR0,{"RD1","08" ,"","Gastos Extraordinarios","Gastos Extraordinarios","Gastos Extraordinarios","Gastos Extraordinarios","Gastos Extraordinarios" } )		  	
	AAdd(aFR0,{"RD1","09" ,"","Compras y Gastos que formaran parte del Costo de Ventas","Compras y Gastos que formaran parte del Costo de Ventas","Compras y Gastos que formaran parte del Costo de Ventas","Compras y Gastos que formaran parte del Costo de Ventas","Compras y Gastos que formaran parte del Costo de Ventas" } )		
	AAdd(aFR0,{"RD1","10" ,"","Adquisiciones de Activos","Adquisiciones de Activos","Adquisiciones de Activos","Adquisiciones de Activos","Adquisiciones de Activos" } )		  	
EndIf     

If cPaisLoc == "BRA"
	//Indicador de Natureza de Retenção
	//Segundo Fiscal Retenção de Rendimentos sujeitos ao Regime Não Cumulativo (PJ Tributada pelo Lucro Real) e ao Regime Cumulativo (PJ Tributada pelo Lucro Presumido/Arbitrado).
	AAdd(aFR0,{"000","001","","Indicador de Natureza de Retenção na Fonte"						,"Indicador de la Modalidad de Retencion"								,"Type of Withholding in the Income Tax"							,"Indicador de Natureza de Retenção na Fonte","Indicador de Natureza de Retenção na Fonte"} ) 
	AAdd(aFR0,{"001","01","","Retenção por Órgãos, Autarquias e Fundaçõe Federais" 				,"Retención de Órganos, Autarquías y Fundaciones Federales"				,"Withholding by Federal Bodies, Autarchy and Foundations"			,"",""})
	AAdd(aFR0,{"001","02","","Retenção por outras Entidades da Administração Pública Federal"	,"Retención por otras Entidades de la Administración Pública Federal"	,"Withholding by other Federal Public Administration Entities"		,"",""})
	AAdd(aFR0,{"001","03","","Retenção por Pessoas Jurídicas de Direito Privado"				,"Retención por Personas Jurídicas de Derecho Privado"					,"Withholding by Legal Entities of Private Company"					,"",""})
	AAdd(aFR0,{"001","04","","Recolhimento por Sociedade Cooperativa"							,"Pago por Sociedad Cooperativa"										,"Payment by Cooperative Organization"								,"",""})
	AAdd(aFR0,{"001","05","","Retenção por Fabricante de Máquinas e Veículos"					,"Retención por Fabricante de Máquinas y Vehículos"						,"Withholding by Machinery and Vehicle Manufactures"				,"",""}) 
	AAdd(aFR0,{"001","99","","Outras Retenções-Rendimentos sujeitos a regra geral de incidência (não cumulativa ou cumulativa)."													,"Otras Retenciones"													,"Other Withholdings"												,"",""})

	//Indicadores criados a partir de 03/2014.
	//Segundo Fiscal Retenção de Rendimentos sujeitos ao Regime Cumulativo, auferido por Pessoa Juridica Tributada pelo Lucro Real.
	AAdd(aFR0,{"001","51","","Retenção por Órgãos, Autarquias e Fundações Federais" 				,"Retención de Órganos, Autarquías y Fundaciones Federales"				,"Withholding by Federal Bodies, Autarchy and Foundations"			,"",""})
	AAdd(aFR0,{"001","52","","Retenção por outras Entidades da Administração Pública Federal"	,"Retención por otras Entidades de la Administración Pública Federal"	,"Withholding by other Federal Public Administration Entities"		,"",""})
	AAdd(aFR0,{"001","53","","Retenção por Pessoas Jurídicas de Direito Privado"				,"Retención por Personas Jurídicas de Derecho Privado"					,"Withholding by Legal Entities of Private Company"					,"",""})
	AAdd(aFR0,{"001","54","","Recolhimento por Sociedade Cooperativa"							,"Pago por Sociedad Cooperativa"										,"Payment by Cooperative Organization"								,"",""})
	AAdd(aFR0,{"001","55","","Retenção por Fabricante de Máquinas e Veículos"					,"Retención por Fabricante de Máquinas y Vehículos"						,"Withholding by Machinery and Vehicle Manufactures"				,"",""}) 
	AAdd(aFR0,{"001","59","","Outras Retenções-Rendimentos sujeitos a regra específica de incidência cumulativa (art. 8 da Lei nro 10.637/2002 e art. 10 da Lei nro 10.833/2003) "	,"Otras Retenciones"													,"Other Withholdings"												,"",""})	
EndIf

dbSelectArea("FR0") 
aAreaFR0 := GetArea()
dbSetOrder(1)
cFilFR0 := xFilial("FR0")
nLenChv := TamSX3("FR0_CHAVE")[1]
nLenTab := TamSX3("FR0_TABELA")[1]
For nI := 1 To Len(aFR0)
	cChave := xFilial("FR0") + PadR(aFR0[nI][01],nLenTab) + PadR(aFR0[nI][02],nLenChv)
	If FR0->(!dbSeek(cChave))
		RecLock("FR0",.T.)
		FR0_FILIAL	:= xFilial("FR0")
		FR0_TABELA	:= aFR0[nI][01]
		FR0_CHAVE	:= aFR0[nI][02]
		FR0_CHVAUX	:= aFR0[nI][03]
		FR0_DESC01	:= aFR0[nI][04] 
		FR0_DESC02	:= aFR0[nI][05]
		FR0_DESC03	:= aFR0[nI][06]
		FR0_DESC04	:= aFR0[nI][07]
		FR0_DESC05	:= aFR0[nI][08]
		MsUnLock()
	Else //Caso encontre e o FR0_CHAVE = 99 alterar a descricao do indicador.	
		If FR0->FR0_CHAVE = '99'
			RecLock("FR0")
			FR0_FILIAL	:= xFilial("FR0")
			FR0_TABELA	:= aFR0[nI][01]
			FR0_CHAVE	:= aFR0[nI][02]
			FR0_CHVAUX	:= aFR0[nI][03]
			FR0_DESC01	:= aFR0[nI][04] 
			FR0_DESC02	:= aFR0[nI][05]
			FR0_DESC03	:= aFR0[nI][06]
			FR0_DESC04	:= aFR0[nI][07]
			FR0_DESC05	:= aFR0[nI][08]
			MsUnLock()
		EndIf		
	EndIf		
	
Next nI              
RestArea(aAreaFR0)
RestArea(aAreaAtu) 
Return()

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa560CProd ³ Autor ³ Jose Lucas          ³ Data ³ 21/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar a existencia ou criar Produto genérico para uso  ³±±
±±³          ³ na execução da MsExecAuto, integração com Compras/Fiscal.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa560CProd(ExpC1)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Código do Produto		    				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA560                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                     
Function Fa560CProd(cProduto)
Local aSavArea := GetArea()
Local cDescri  := ""

DEFAULT cProduto := ""

If __LANGUAGE == "PORTUGUESE"			
	cDescri := If(cProduto$"499","PRESTACAO DE CONTAS","DESPESAS BANCARIAS")
ElseIf __LANGUAGE == "SPANISH"			
	cDescri := If(cProduto$"499","RENDICION DE GASTOS","GASTOS BANCARIOS")		
ElseIf __LANGUAGE == "ENGLISH"		
	cDescri := If(cProduto$"499","RENDERING OF ACCOUNTS","BANK COSTS")
Endif	                                              

SB1->(dbSetOrder(1))
If !SB1->(dbSeek(xFilial("SB1")+cProduto))
   	RecLock("SB1",.T.)
   	SB1->B1_FILIAL := xFilial("SB1")
   	SB1->B1_COD    := cProduto   	            
   	SB1->B1_DESC   := cDescri
   	SB1->B1_TIPO   := "PA"
	SB1->B1_GRUPO  := "00007"
	SB1->B1_LOCPAD := "01"
	SB1->B1_UM     := "UN"
	MsUnLock()
EndIf	
RestArea(aSavArea)
Return	
	
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa560CTES  ³ Autor ³ Jose Lucas          ³ Data ³ 21/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar a existencia ou criar TES genérico para uso na   ³±±
±±³          ³ execução da MsExecAuto, integração com Compras/Fiscal.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa560Ctes(ExpC1)					                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Código do TES			    				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA560                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                     
Function Fa560CTes(cTES)
Local aSavArea := GetArea()
Local cTexto   := ""
Local aSFC     := {}   
Local aRegSFC  := {}
Local nCount   := 0     
Local nCntLin  := 0
Local nCntCol  := 0

DEFAULT cTES := ""

If __LANGUAGE == "PORTUGUESE"			
	cTexto := If(cTES$"499","PRESTACAO DE CONTAS","DESPESAS BANCARIAS")
ElseIf __LANGUAGE == "SPANISH"			
	cTexto := If(cTES$"499","RENDICION DE GASTOS","GASTOS BANCARIOS")		
ElseIf __LANGUAGE == "ENGLISH"		
	cTexto := If(cTES$"499","RENDERING OF ACCOUNTS","BANK COSTS")
Endif

SF4->(dbSetOrder(1))
If !SF4->(dbSeek(xFilial("SF4")+cTES))
   	RecLock("SF4",.T.)
   	SF4->F4_FILIAL  := xFilial("SF4")
   	SF4->F4_CODIGO  := cTES       	            
   	SF4->F4_TIPO    := "E"
   	SF4->F4_TEXTO   := cTexto 
   	SF4->F4_CF      := "112"
	SF4->F4_DUPLIC  := "N"
	SF4->F4_ESTOQUE := "N"
	SF4->F4_QTDZERO := "2"
	If AllTrim(cPaisLoc) <> "BRA" 
		SF4->F4_GERALF  := "1"
	EndIf
	SF4->F4_LIVRO   := "M100LARG"
	MsUnLock()      
	SFC->(dbSetOrder(1))
	If SFC->(dbSeek(xFilial("SFC")+"012"))
		While SFC->(!Eof()) .and. SFC->FC_FILIAL == xFilial("SFC") .and. SFC->FC_TES == "012"
			aRegSFC := {}
			For nCount := 1 To SFC->(FCount())
				AADD(aRegSFC,{SFC->(FieldName(nCount)),SFC->(FieldGet(nCount))})
			Next nCount  
			AADD(aSFC,AClone(aRegSFC))
			SFC->(dbSkip())
		End
	EndIf
	If Len(aSFC) > 0
		SFC->(dbSetOrder(1))
		If ! SFC->(dbSeek(xFilial("SFC")+cTES))
			For nCntLin := 1 To Len(aSFC)
				RecLock("SFC",.T.)
		 		For nCntCol := 1 To SFC->(FCount())
		 			If AllTrim(aSFC[nCntLin][nCntCol][1]) == "FC_TES"
						SFC->FC_TES := cTES	
		 			Else	
		   				SFC->(FieldPut(SFC->(FieldPos(aSFC[nCntLin][nCntCol][1])),aSFC[nCntLin][nCntCol][2]))
		   			EndIf	
				Next nCntCol
			    MsUnLock()
			Next nCntLin
		EndIf	
	EndIf					   		
EndIf	
RestArea(aSavArea)
Return	
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa560CCond ³ Autor ³ Jose Lucas          ³ Data ³ 21/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar a existencia ou criar a Condicao genérica para   ³±±
±±³          ³ uso na MsExecAuto, integração com Compras/Fiscal.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa560CProd(ExpC1)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Código do Produto		    				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA560                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                     
Function Fa560CCond(cCondicao)
Local aSavArea := GetArea()
Local cDescri  := ""

DEFAULT cCondicao := ""
If __LANGUAGE == "PORTUGUESE"			
	cDescri := If(cCondicao$"499","PREST. CONTAS","DESP. BANCARIAS")
ElseIf __LANGUAGE == "SPANISH"			
	cDescri := If(cCondicao$"499","REND. GASTOS","GASTOS BANC.")		
ElseIf __LANGUAGE == "ENGLISH"		
	cDescri := If(cCondicao$"499","REND. ACCOUNTS","BANK COSTS")
Endif

SE4->(dbSetOrder(1))
If !SE4->(dbSeek(xFilial("SE4")+cCondicao))
   	RecLock("SE4",.T.)
   	SE4->E4_FILIAL := xFilial("SE4")
   	SE4->E4_CODIGO := cCondicao     	            
   	SE4->E4_TIPO   := "1"    
   	SE4->E4_COND   := "0" //A vista
	SE4->E4_DESCRI := cDescri   
	SE4->E4_DDD    := "D"
	SE4->E4_ACRES  := "N"
	MsUnLock()
EndIf	
RestArea(aSavArea)
Return	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FinAtuSX  ºAutor  ³Marcos R. Pires     º Data ³  05/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua ajustes no dicionario para contemplar os requisitos º±±
±±º          ³ da release 11.5                                            º±±
±±º          ³ Funcao gerada com base na rotina FIN.PRW                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinAtuSX()
Local aSaveArea	:= GetArea()
Local aAreaSX3   := SX3->(GetArea())
Local aAreaSX6   := SX6->(GetArea())
Local aAreaSX7   := SX7->(GetArea())
Local aAreaSXB   := SXB->(GetArea())
Local aAreaSX5   := SX5->(GetArea())
Local aSX6			:= {}
Local aSX7			:= {}
Local aAjSXB		:= {}
Local aEstrut		:= {}
Local i				:= 0
Local j				:= 0
Local nX			:= 0
Local nTamFilial	:= 0
Local cPosCpo		:= 0
Local aRecnoCpo		:= {}
Local aAtuSx5       := {}

//Obtem o tamanho do codigo da filial
dbSelectArea("SXG")
dbSetOrder(1)
nTamFilial := If(dbSeek("033"),SXG->XG_SIZE,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao/Alteracao SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "ARG"
		FINX3Field( "E2_CODAPRO"	, "X3_RELACAO"	, 'IIF(FindFunction("FA050Aprov") .AND. Inclui,FA050Aprov(M->E2_MOEDA),"")')
		FINX3Field( "E2_CODAPRO"	, "X3_VALID"	, "Vazio() .Or. FA050VldAp(M->E2_CODAPRO,M->E2_MOEDA)" )
		FINX3Field( "E2_MOEDA"		, "X3_TRIGGER"	, "S" )
		FINX3Field( "FRP_CODSUP"	, "X3_USADO"	, "€€€€€€€€€€€€€€€" )
		FINX3Field( "EU_CODSUP"		, "X3_USADO"	, "€€€€€€€€€€€€€€€" )
		FINX3Field( "ET_USUARIO"	, "X3_RELACAO"	, "If(!Inclui,Fa550USR(SET->ET_CODUSR),'')" )
		FINX3Field( "EU_CODAPRO"	, "X3_VALID"	, "ExistCpo( 'FRP', M->EU_CODAPRO ) .And. FA050VldAp(M->EU_CODAPRO,M->EU_MOEDA)" )
		FINX3Field( "EU_MOEDA"		, "X3_TRIGGER"	, "S" )		
	EndIf
	
	//Ajustar a ordem do campo ET_APROVA para ser subsequente ao campo ET_CODAPRO
	dbSelectArea("SX3")
	dbSetOrder(2) //X3_CAMPO
	If dbSeek("ET_CODUSR")
		cPosCpo := Soma1(SX3->X3_ORDEM)
		If dbSeek("ET_USUARIO") .And. SX3->X3_ORDEM != cPosCpo
			dbSetOrder(1) //X3_ARQUIVO+X3_ORDEM
			If dbSeek("SET"+cPosCpo)

				While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "SET") .And. (SX3->X3_CAMPO != "ET_USUARIO")
					Aadd(aRecnoCpo,SX3->(Recno()))
				SX3->(dbSkip())
				EndDo
				
				If !Empty(aRecnoCpo)
					//Corrige a ordem do campo ET_USUARIO
					dbSetOrder(2) //X3_CAMPO
					If dbSeek("ET_USUARIO")
						RecLock("SX3",.F.)
						SX3->X3_ORDEM := cPosCpo
						SX3->(MsUnlock())
					EndIf
					//Corrige a ordem dos demais campos	                    
					For nX := 1 To Len(aRecnoCpo)
						SX3->(dbGoto(aRecnoCpo[nX]))
						RecLock("SX3",.F.)
						SX3->X3_ORDEM := Soma1(SX3->X3_ORDEM)
						SX3->(MsUnlock())						
					Next nX
				EndIf
			EndIf
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao/Alteracao SX6³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "ARG"
		//Aprovador padrão por moeda
		For nX := 1 To __nQuantas
			aAdd(aSX6,{Space(nTamFilial),'MV_FINAP'+StrZero(nX,2),'C',;
				'Código do aprovador genérico para titulos na moeda'	,'Código do aprovador genérico para titulos na moeda'	,'Código do aprovador genérico para titulos na moeda'	,;
				StrZero(nX,2)											,StrZero(nX,2)											,StrZero(nX,2)											,;
				''														,''														,''														,;
				'','','','S','S'})
		Next nX
	
		//Remocao do parametro MV_FINALAP para utilizacao dos parametros MV_FINAPXX  
		dbSelectArea("SX6")
		dbSetOrder(1)
		If dbSeek(SPACE(nTamFilial)+"MV_FINALAP")
			RecLock("SX6",.F.)	
			SX6->(dbDelete())
			SX6->(MsUnlock())
		Endif
	EndIf
	
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
					"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"} 
	
	//Gravacao SX6
	dbSelectArea("SX6")
	dbSetOrder(1)
	For i:= 1 To Len(aSX6)
		If !Empty(aSX6[i][2])
			If !dbSeek(aSX6[i,1]+aSX6[i,2])
				RecLock("SX6",.T.)
				For j:=1 To Len(aSX6[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
					EndIf
				Next j
				SX6->(MsUnLock())
			EndIf
		EndIf
	Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao/Alteracao SX7³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "ARG"
		aAdd(aSX7,{'E2_MOEDA','001','Fa050Aprov(M->E2_MOEDA)','E2_CODAPRO','P','N','',0,'','S',''})
		aAdd(aSX7,{'EU_MOEDA','001','CRIAVAR("EU_CODAPRO",.F.)'	,'EU_CODAPRO','P','N','',0,'','S',''})
		aAdd(aSX7,{'EU_MOEDA','002','CRIAVAR("EU_APROVA",.F.)'	,'EU_APROVA ','P','N','',0,'','S',''})
	EndIf

	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

	//Gravacao SX7
	dbSelectArea("SX7")
	dbSetOrder(1)
	For i:= 1 To Len(aSX7)
		If !Empty(aSX7[i][1])
			If !dbSeek(PadR(aSX7[i,1],Len(SX7->X7_CAMPO))+aSX7[i,2])
				RecLock("SX7",.T.)
				For j:=1 To Len(aSX7[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
					EndIf
				Next j
				MsUnLock()
			EndIf
		EndIf
	Next i	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao/Alteracao SXB³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "ARG"	
		//Ajuste devido lentidao ao utilizar a funcao UsrRetName
		aAdd(aAjSXB, {"FRP","4","01","02",{"XB_CONTEM", "FWGetUserName(FRP->FRP_USER)"}})
	EndIf
	
	//Gravacao SXB
	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aAjSXB)
		If !Empty(aAjSXB[i][1])
			If dbSeek(PadR(aAjSXB[i,1], Len(SXB->XB_ALIAS))+aAjSXB[i,2]+aAjSXB[i,3]+aAjSXB[i,4])
				If Upper(AllTrim(FieldGet(FieldPos(aAjSXB[i,5,1])))) # Upper(AllTrim(aAjSXB[i,5,2]))
					RecLock("SXB",.F.)
					If !Empty(FieldName(FieldPos(aAjSXB[i,5,1])))
						FieldPut(FieldPos(aAjSXB[i,5,1]),aAjSXB[i,5,2])
					EndIf
					MsUnLock()
				EndIf
			EndIf
		EndIf
	Next i
                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao/Alteracao SX5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cPaisLoc <> "BRA"
	    Aadd(aAtuSx5, {"G0","20","Hoja de Cheque anulada p/ satisfaccion del cliente"})
	    Aadd(aAtuSx5, {"G0","48","Cheque superior a $100,00 sin indicacion del favorecido"})
	    Aadd(aAtuSx5, {"G0","56","Transferencia insuficiente para la finalidad indicada"})
	     
	    for i := 1 to Len(aATuSx5)
			if  SX5->(DbSeek(xFilial("SX5")+aAtuSx5[i,1]+aAtuSx5[i,2]))
				RecLock("SX5",.F.)
   		    	Replace X5_DESCSPA With aAtuSx5[i,3]
   			 	SX5->(MsUnlock()) 
			endif
    	next
    endif	
    
RestArea(aAreaSX5)
RestArea(aAreaSXB)
RestArea(aAreaSX7)
RestArea(aAreaSX6)
RestArea(aAreaSX3)
RestArea(aSaveArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FinaAtuFJSºAutor  ³Jair Ribeiro        º Data ³  08/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Conteudo padrao Tabela modo de pagamento                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FinaAtuFJS()
Local nI		:= 0
Local nJ		:= 0
Local aEstrut	:= {}
Local aFJS		:= {}
Local aArea		:= FJS->(GetArea()) 
Local cFilFJS	:= xFilial("FJS")

aEstrut := {"FJS_FILIAL","FJS_TIPO","FJS_CARTE","FJS_DESC","FJS_RCOP","FJS_TRANS","FJS_TERCEI","FJS_BLOQ","FJS_TIPOIN"}

If cPaisLoc == "ARG"
	aAdd(aFJS,{cFilFJS,"CH"		,"3","Cheque"					,"1","2","4","2","CH"})
	aAdd(aFJS,{cFilFJS,"PGR"	,"1","Pagaré"					,"1","2","1","2","DC"})
	aAdd(aFJS,{cFilFJS,"RI"		,"1","Retención IVA"			,"3","2","4","2","RI"})
	aAdd(aFJS,{cFilFJS,"RG"		,"1","Retención ganancias"		,"3","2","4","2","RG"})
	aAdd(aFJS,{cFilFJS,"RB"		,"1","Retención Ing. Brutos"	,"3","2","4","2","RB"})
	aAdd(aFJS,{cFilFJS,"RS"		,"1","SUSS"						,"3","2","4","2","RS"})
	aAdd(aFJS,{cFilFJS,"EF"		,"3","En efectivo"				,"2","2","4","2","EF"})
	aAdd(aFJS,{cFilFJS,"TF"		,"3","Depósito"					,"2","2","4","2","TF"})
ElseIf cPaisLoc == "COS"
	aAdd(aFJS,{cFilFJS,"CH"		,"3","Cheque"					,"1","2","4","2","CH"})
	aAdd(aFJS,{cFilFJS,"EF"		,"3","En efectivo"				,"2","2","4","2","EF"})
	aAdd(aFJS,{cFilFJS,"TF"		,"3","Depósito"					,"2","2","4","2","TF"})	
EndIf

DbSelectArea("FJS")
FJS->(DbSetOrder(1)) //FJS_FILIAL+FJS_TIPO
FJS->(DbGoTop())
If FJS->(EOF()) 
	For nI := 1 To Len(aFJS)
		If !FJS->(DbSeek(PadR(aFJS[nI,1],TamSx3("FJS_FILIAL")[1])+PadR(aFJS[nI,2],TamSx3("FJS_TIPO")[1])))
			FJS->(RecLock("FJS",.T.))
			For nJ:=1 to Len(aEstrut)
				If FJS->(FieldPos(aEstrut[nJ]))> 0
					FJS->(FieldPut(FieldPos(aEstrut[nJ]),aFJS[nI,nJ]))
				EndIf
			Next nJ
			FJS->(MsUnlock()) 
		EndIf
	Next nI
EndIf
FJS->(RestArea(aArea))
Return



//---------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc} FinaAtuSEB
Função para popular tabela SEB na inicialização do SIGAFIN
Facilitador para uso do CNAB

@sample FinaAtuSEB()
@author Mauricio Pequim Jr
@since 17/05/13
@version 1.0

/*/
//---------------------------------------------------------------------------------------------------------

Static Function FinaAtuSEB()
Local nI		:= 0
Local nJ		:= 0
Local aEstrut	:= {}
Local aSEB		:= {}
Local aArea		:= SEB->(GetArea()) 
Local cFilSEB	:= xFilial("SEB")
Local nTamFil	:= TamSx3("EB_FILIAL")[1]
Local nTamBco	:= TamSx3("EB_BANCO")[1]
Local nTamRefb	:= TamSx3("EB_REFBAN")[1]
Local nTamTipo	:= TamSx3("EB_TIPO")[1]

aEstrut := {"EB_FILIAL","EB_BANCO","EB_REFBAN","EB_TIPO","EB_OCORR","EB_DESCRI","EB_MOTSIS","EB_MOTBAN","EB_DESCMOT"}

aAdd(aSEB,{cFilSEB,'001','01','E','01','REGISTRO DE TITULOS','','',''})
aAdd(aSEB,{cFilSEB,'001','02','E','02','SOLICITACAO DE BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'001','03','E','31','PEDIDO DE DEBITO EM CONTA','','',''})
aAdd(aSEB,{cFilSEB,'001','04','E','04','CONCESSAO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'001','05','E','05','CANCELAMENTO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'001','06','E','06','ALTERACAO VCTO. DE TITULO','','',''})
aAdd(aSEB,{cFilSEB,'001','07','E','07','ALT.NUMERO CONTROLE DO PARTIC.','','',''})
aAdd(aSEB,{cFilSEB,'001','08','E','08','ALT.NUMERO TIT.DADO AO CEDENTE','','',''})
aAdd(aSEB,{cFilSEB,'001','09','E','09','INSTRUCAO PARA PROTESTAR','','',''})
aAdd(aSEB,{cFilSEB,'001','10','E','10','INSTRUCAO PARA SUSTAR PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'001','11','E','10','INSTRUCAO PARA DISPENSAR JUROS','','',''})
aAdd(aSEB,{cFilSEB,'001','12','E','31','ALT.NOME E ENDERECO DO SACADO','','',''})
aAdd(aSEB,{cFilSEB,'001','16','E','','ALT JUROS DE MORA','','',''})
aAdd(aSEB,{cFilSEB,'001','00','P','06','PAGAMENTO EFETUADO','','',''})
aAdd(aSEB,{cFilSEB,'001','01','P','03','INSUFICIENCIA DE FUNDOS','','',''})
aAdd(aSEB,{cFilSEB,'001','02','P','03','DEBITO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'001','03','P','01','DEBITO AUTORIZADO PELA AGENCIA','','',''})
aAdd(aSEB,{cFilSEB,'001','AA','P','03','CONTROLE INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AB','P','03','TIPO DE OPERACAO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AC','P','03','TIPO DE SERVICO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AD','P','03','FORMA LANCAMENTO INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'001','AE','P','03','TIPO/NUM.INSCRICAO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AF','P','03','CODIGO CONVENIO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AG','P','03','AGENCIA/CONTA INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AH','P','03','No SEQUENCIAL REG.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AI','P','03','CODIGO SEGMENTO DET.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AJ','P','03','TIPO MOVIMENTO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AK','P','03','CODIGO CAMARA COMP.BANCO','','',''})
aAdd(aSEB,{cFilSEB,'001','AL','P','03','CODIGO BANCO FAVOR.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AM','P','03','AGENCIA MANTEDORA CONTA INVALI','','',''})
aAdd(aSEB,{cFilSEB,'001','AN','P','03','CONTA/DV INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'001','AO','P','03','NOME FAVORECIDO NAO INFORMADO','','',''})
aAdd(aSEB,{cFilSEB,'001','AP','P','03','DATA LANCAMENTO INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'001','AQ','P','03','TIPO/QUANT.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AR','P','03','VALOR LANCAMENTO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AS','P','03','AVISO FAVORECIDO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AT','P','03','NUM.INSCRICAO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AU','P','03','ENDERECO NAO INFORMADO','','',''})
aAdd(aSEB,{cFilSEB,'001','AV','P','03','NUMERO NAO INFORMADO','','',''})
aAdd(aSEB,{cFilSEB,'001','AW','P','03','CIDADE FAVORECIDO NAO INFORMAD','','',''})
aAdd(aSEB,{cFilSEB,'001','AX','P','03','CEP FAVORECIDO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AY','P','03','SIGLA DO ESTADO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','AZ','P','03','CODIGO NOME BANCO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','BB','P','03','SEU NUMERO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','BD','P','03','CONFIRMACAO PAGAMENTO AGENDADO','','',''})
aAdd(aSEB,{cFilSEB,'001','CA','P','03','COD.BARRAS-BANCO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','CB','P','03','COD.BARRAS-MOEDA INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'001','CC','P','03','COD.BARRAS-DIG.VERIF.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','CD','P','03','COD.BARRAS-VALOR TITULO INVALI','','',''})
aAdd(aSEB,{cFilSEB,'001','CE','P','03','COD.BARRAS-CAMPO LIVRE INVALID','','',''})
aAdd(aSEB,{cFilSEB,'001','HA','P','03','LOTE NAO ACEITO','','',''})
aAdd(aSEB,{cFilSEB,'001','HB','P','03','INSCR.EMPRESA INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'001','HC','P','03','CONVENIO EMPRESA INEXISTENTE','','',''})
aAdd(aSEB,{cFilSEB,'001','HD','P','03','AG/CONTA INEXISTENTE','','',''})
aAdd(aSEB,{cFilSEB,'001','HE','P','03','TIPO SERVICO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','HF','P','03','CONTA COM SALDO INSUFICIENTE','','',''})
aAdd(aSEB,{cFilSEB,'001','HG','P','03','LOTE FORA DE SEQUENCIA','','',''})
aAdd(aSEB,{cFilSEB,'001','HH','P','03','LOTE SERVICO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','TA','P','03','LOTE NAO ACEITO - TOTAIS DIFER','','',''})
aAdd(aSEB,{cFilSEB,'001','02','R','02','CONFIMACAO ENTRADA DE TITULO','','',''})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','09','DATA DE VENC. INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','01','IDENTIFICACAO INVALIDA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','02','VARIACAO CART.INVALIDA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','03','VL. JUROS P/UM DIA INV'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','04','VALOR DESC.INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','05','ESP.TIT.INV.CART/VAR'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','07','PREF.AGEND.USUS.INV.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','06','ESP.VALOR VAR. INVAL.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','08','VL.TITULO/APOLICE INV.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','10','FORA PRAZO/SOM.CART.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','11','INEXIST.MARG.DESCONTO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','12','BCO.SEM AG. SACADO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','13','RAZOES CADASTRAIS'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','14','SAC.INTERLIG.C/SACADOR'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','15','TIT.SAC.CONTRA ORG.PUB'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','16','TIT.PREENCH.IRREGULAR'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','17','TITULO RASURADO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','18','ENDERECO INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','19','COD.CEDENTE INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','20','NOME/END.CLIENT.INVAL.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','21','CARTEIRA INVALIDA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','22','QT.VALOR VARIAV.INVAL.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','23','FAIXA NUMERO EXCEDIDA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','24','VALOR ABAT.INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','25','NUM TIT. CEDENT.INVAL.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','26','VALOR IOF INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','27','NOME INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','28','DATA VENC. INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','29','ENDERECO NAO INFORMADO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','30','REG.TITULO JA LIQUID.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','31','NUM.BORDERO INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','32','NOME PES.AUT.INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','33','NUMERO JA EXISTENTE'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','34','NUM.PREST.CONTR.INVAL.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','35','PERC.DESCONTO INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','36','DIAS PROTESTO INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','37','DATA EMISSAO INVALIDA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','38','DATA VENC.ANT.DO TIT.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','39','COMAND.ALTER.INDEVIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','40','TIPO MOEDA INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','41','ABAT.NAO PERMITIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','42','CEP SACADO INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','43','COD.UNID.VAR.INCOMPAT.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','44','DADOS P/DEBITO INVAL.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','45','CART./VAR/ ENCERRADA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','46','CONVENIO ENCERRADO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','47','VAL.DIVERSO DO INFORM.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','48','MOTIVO BAIXA INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','49','ABATIMENTO NAO CONSTA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','50','COMAND.INCOMPATIVEL'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','51','COD.CONVENENTE INV.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','52','VALOR ABATIM.INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','53','TIT.COM SITUACAO PRET.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','54','TITULO FORA PRAZO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','55','VENC. FORA LIMITES'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','56','TIT.NAO PERT.CONVEN.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','57','VARIACAO INCOMPATIVEL'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','58','IMPOS.TRANSF.P/CART.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','59','TITULO VENCIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','60','PRAZO INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','61','TIT.JA FICH.P/PROTEST.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','62','SITUACAO DEB.INVALIDA'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','63','DV. NOS.NUM.INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','64','NAO PASSIVEL DEB/BAIX.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','65','TIT.NAO ENC.CARTORIO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','67','TITULO/CARNE REJEITADO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','80','NOSSO NUM. INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','81','DT.CONCESSAO DESC.INV.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','82','CEP SACADO INVALIDO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','83','CART/VAR.NAO LOCALIZ.'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','84','TITULO NAO LOCALIZADO'})
aAdd(aSEB,{cFilSEB,'001','03','R','03','COMANDO RECUSADO','01','99','OUTROS MOTIVOS'})
aAdd(aSEB,{cFilSEB,'001','06','R','06','LIQUIDACAO NORMAL','','',''})
aAdd(aSEB,{cFilSEB,'001','07','R','06','LIQUIDACAO POR CONTA','','',''})
aAdd(aSEB,{cFilSEB,'001','08','R','06','LIQUIDACAO POR SALDO','','',''})
aAdd(aSEB,{cFilSEB,'001','09','R','09','BAIXA DE TITULO','','',''})
aAdd(aSEB,{cFilSEB,'001','10','R','10','BAIXA SOLICITADA','','',''})
aAdd(aSEB,{cFilSEB,'001','11','R','11','TITULOS EM SER','','',''})
aAdd(aSEB,{cFilSEB,'001','12','R','12','ABATIMENTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','13','R','13','ABATIMENTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'001','14','R','14','ALTERACAO VENCIMENTO DO TITULO','','',''})
aAdd(aSEB,{cFilSEB,'001','15','R','08','LIQUIDACAO EM CARTORIO','01','09','LIQUIDACAO EM CARTORIO'})
aAdd(aSEB,{cFilSEB,'001','16','R','14','ALTERACAO DE JUROS MORA','','',''})
aAdd(aSEB,{cFilSEB,'001','19','R','19','CONFIR.RECEB.INSTR..P/PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'001','20','R','30','DEBITO EM CONTA','','',''})
aAdd(aSEB,{cFilSEB,'001','21','R','14','ALTERACAO DO NOME DO SACADO','','',''})
aAdd(aSEB,{cFilSEB,'001','22','R','14','ALTERACAO ENDERECO SACADO','','',''})
aAdd(aSEB,{cFilSEB,'001','23','R','23','INDICACAO ENCAMIN. A CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'001','24','R','34','SUSTAR PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'001','25','R','25','DISPENSAR JUROS','','',''})
aAdd(aSEB,{cFilSEB,'001','28','R','29','MANUTENCAO TITULO VENCIDO','','',''})
aAdd(aSEB,{cFilSEB,'001','96','R','33','DESPESAS DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'001','97','R','33','DESPESAS DE SUSTACAO PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'001','98','R','30','DEBITO DE CUSTAS ANTECIPADAS','','',''})
aAdd(aSEB,{cFilSEB,'033','01','E','01','REMESSA','','',''})
aAdd(aSEB,{cFilSEB,'033','02','E','02','PEDIDO DE BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'033','04','E','04','CONCESSAO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'033','05','E','05','CANCELAMENTO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'033','06','E','06','ALTERACAO DO VENCIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'033','07','E','07','ALT. NUMERO CONT.CEDENTE','','',''})
aAdd(aSEB,{cFilSEB,'033','08','E','08','ALTERACAO DO SEU NUMERO','','',''})
aAdd(aSEB,{cFilSEB,'033','09','E','09','PROTESTAR','','',''})
aAdd(aSEB,{cFilSEB,'033','18','E','18','CANCELAR O PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'033','00','R','06','DEBITO EFETUADO','','',''})
aAdd(aSEB,{cFilSEB,'033','01','R','03','TITULO NAO EXISTE','','',''})
aAdd(aSEB,{cFilSEB,'033','02','R','02','ENTRADA CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'033','03','R','03','ENTRADA REJEITADA','','',''})
aAdd(aSEB,{cFilSEB,'033','06','R','06','LIQUIDACAO NORMAL','','',''})
aAdd(aSEB,{cFilSEB,'033','07','R','06','LIQ. POR CONTA','','',''})
aAdd(aSEB,{cFilSEB,'033','08','R','08','LIQUIDACAO POR SALDO','','',''})
aAdd(aSEB,{cFilSEB,'033','09','R','10','BAIXA AUTOMATICA','','',''})
aAdd(aSEB,{cFilSEB,'033','10','R','10','TIT. BAIX. CONF. INSTRUCAO','','',''})
aAdd(aSEB,{cFilSEB,'033','12','R','12','ABATIMENTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'033','13','R','13','ABATIMENTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'033','14','R','14','VENCIMENTO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'033','15','R','23','CONFIRMACAO DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'033','16','R','16','TIT. JA BAIXADO/LIQUIDADO','','',''})
aAdd(aSEB,{cFilSEB,'033','17','R','08','PAGO EM CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'033','21','R','23','TIT. ENVIADO A CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'033','22','R','21','TIT. RETIRADO DE CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'033','24','R','33','CUSTAS DE CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'033','25','R','19','PROTESTAR TITULO','','',''})
aAdd(aSEB,{cFilSEB,'033','26','R','21','SUSTAR PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'033','99','R','03','CANCELADO CONFORME SOLICITACAO','','',''})
aAdd(aSEB,{cFilSEB,'104','01','E','01','REMESSA','','',''})
aAdd(aSEB,{cFilSEB,'104','02','E','02','PEDIDO DE BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'104','03','E','04','CONCESSAO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'104','04','E','05','CANCELAMENTO DO ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'104','05','E','06','ALTERACAO DO VENCIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'104','06','E','07','ALTERACAO DO USO DA EMPRESA','','',''})
aAdd(aSEB,{cFilSEB,'104','07','E','10','ALTERACAO PRAZO DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'104','08','E','31','ALTERACAO PRAZO DE DEVOLUCAO','','',''})
aAdd(aSEB,{cFilSEB,'104','09','E','31','ALTERACAO DE OUTROS DADOS','','',''})
aAdd(aSEB,{cFilSEB,'104','10','E','31','ALT DE DADOS C/ EMISSAO / BLOQ','','',''})
aAdd(aSEB,{cFilSEB,'104','11','E','10','ALTER OPCAO PROTESTO P/DEVOLUC','','',''})
aAdd(aSEB,{cFilSEB,'104','12','E','09','ALTER OPCAO DEVOLUCAO P/PROTES','','',''})
aAdd(aSEB,{cFilSEB,'104','01','R','02','ENTRADA CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'104','02','R','06','BAIXA CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'104','03','R','12','ABATIMENTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'104','04','R','13','ABATIMENTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'104','05','R','14','VENCIMENTO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'104','06','R','14','USO DA EMPRESA - ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'104','07','R','14','PRAZO DE PROTESTO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'104','08','R','14','PRAZO DE DEVOLUCAO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'104','09','R','04','ALTERACAO CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'104','10','R','14','ALT. COM REEMISSAO DE BLOQUEIO','','',''})
aAdd(aSEB,{cFilSEB,'104','11','R','21','ALT. OPCAO PROTESTO DEVOLUCAO','','',''})
aAdd(aSEB,{cFilSEB,'104','12','R','19','ALT. OPCAO DEVOLUCAO PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'104','20','R','11','EM SER','','',''})
aAdd(aSEB,{cFilSEB,'104','21','R','06','LIQUIDACAO','','',''})
aAdd(aSEB,{cFilSEB,'104','22','R','08','LIQUIDACAO EM CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'104','23','R','10','BAIXA POR DEVOLUCAO','','',''})
aAdd(aSEB,{cFilSEB,'104','24','R','10','BAIXA POR FRANCO PAGAMENTO','','',''})
aAdd(aSEB,{cFilSEB,'104','25','R','32','BAIXA POR PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'104','26','R','23','TITULO ENVIADO PARA CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'104','27','R','21','SUSTACAO DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'104','28','R','21','ESTORNO PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'104','29','R','21','ESTORNO DE SUSTACAO PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'104','30','R','04','ALTERACAO DE TITULO','','',''})
aAdd(aSEB,{cFilSEB,'104','31','R','29','TARIFA SOBRE TITULO VENCIDO','','',''})
aAdd(aSEB,{cFilSEB,'104','32','R','26','OUTRAS TARIFAS ALTERACAO','','',''})
aAdd(aSEB,{cFilSEB,'104','33','R','04','ESTORNO BAIXA/LIQUIDACAO','','',''})
aAdd(aSEB,{cFilSEB,'104','34','R','04','TRANSF CART/ENTRADA','','',''})
aAdd(aSEB,{cFilSEB,'104','35','R','','TRANSF CART/BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','01','MOVIMENTO SEM CEDENTE'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','02','MOVIMENTO SEM TITULO C'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','21','AGENCIA NAO ENCONTRADA'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','08','MOVIMENTO PARA TITULO'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','09','NOSSO NUMERO NAO PERTE'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','10','INCLUSAO DE TITULO JA'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','22','AGENCIA CEDENTE'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','12','MOVIMENTO DUPLICADO'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','13','ENTRADA INVALIDA'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','20','CEP NAO ENCONTRADO'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','45','DATA VENCIMENTO COM PR'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','49','MOVIMENTO INVALIDO'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','50','MOVIMENTO INVALIDO CAR'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','54','FAIXA CEP DA AGENCIA C'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','55','TITULO OPCAO DE DEVOLU'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','56','PROCESSO DE PROTESTO E'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','57','TITULO OPCAO PROTESTO'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','58','PROCESSO DEVOLUCAO EM'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','59','NOV PRZ PROTEST/DEV IN'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','76','ALT PRZ PROTEST INVALI'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','77','ALT PRZ DEVOLUC INVALI'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','81','CEP DO SACADO INVALIDO'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','82','CGC/CPF DO SACADO INVA'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','83','NRO DOC (SEU NUM) INVA'})
aAdd(aSEB,{cFilSEB,'104','99','R','03','REGISTRO REJEITADO','01','84','PROT INV P/ TIT SEM NR'})
aAdd(aSEB,{cFilSEB,'237','01','E','01','REMESSA','','',''})
aAdd(aSEB,{cFilSEB,'237','02','E','02','PEDIDO DE BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'237','04','E','04','CONCESSAO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'237','05','E','05','CANC ABAT CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','06','E','06','ALTERACAO DE VENCIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'237','07','E','07','ALT DO CONTROLE PARTICIPANTE','','',''})
aAdd(aSEB,{cFilSEB,'237','08','E','08','ALTERACAO DE SEU NUMERO','','',''})
aAdd(aSEB,{cFilSEB,'237','09','E','09','PEDIDO DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'237','18','E','18','SUSTAR PROTESTO E BAIXAR TITUL','','',''})
aAdd(aSEB,{cFilSEB,'237','19','E','18','SUSTAR PROT E MANTER EM CARTEI','','',''})
aAdd(aSEB,{cFilSEB,'237','22','E','07','TRANSF CESSAO CRED ID PROD 10','','',''})
aAdd(aSEB,{cFilSEB,'237','23','E','07','TRANSFERENCIA ENTRE CARTEIRAS','','',''})
aAdd(aSEB,{cFilSEB,'237','24','E','07','DEV TRANSFERENCIA ENTRE CARTEI','','',''})
aAdd(aSEB,{cFilSEB,'237','31','E','07','ALTERACAO DE OUTROS DADOS','','',''})
aAdd(aSEB,{cFilSEB,'237','35','E','07','DESAGEND DO DEB AUTOMATICO','','',''})
aAdd(aSEB,{cFilSEB,'237','68','E','07','ACERTO NOS DADOS RATEIO CREDIT','','',''})
aAdd(aSEB,{cFilSEB,'237','69','E','07','CANC RATEIO DE CREDITO','','',''})
aAdd(aSEB,{cFilSEB,'237','00','P','01','PAGAMENTO EFETUADO','','',''})
aAdd(aSEB,{cFilSEB,'237','01','P','03','INSUFICIENCIA DE FUNDOS','','',''})
aAdd(aSEB,{cFilSEB,'237','02','P','03','DEBITO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'237','03','P','03','DEBITO AUTORIZADO PELA AGENCIA','','',''})
aAdd(aSEB,{cFilSEB,'237','AA','P','03','CONTROLE INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AB','P','03','TIPO DE OPERACAO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AC','P','03','TIPO DE SERVICO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AD','P','03','FORMA LANCAMENTO INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'237','AE','P','03','TIPO/NUM.INSCRICAO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AF','P','03','CODIGO CONVENIO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AG','P','03','AGENCIA/CONTA INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AH','P','03','No SEQUENCIAL REG.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AI','P','03','CODIGO SEGMENTO DET.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AJ','P','03','TIPO MOVIMENTO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AK','P','03','CODIGO CAMARA COMP.BANCO','','',''})
aAdd(aSEB,{cFilSEB,'237','AL','P','03','CODIGO BANCO FAVOR.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AM','P','03','AGENCIA MANTEDORA CONTA INVALI','','',''})
aAdd(aSEB,{cFilSEB,'237','AN','P','03','CONTA/DV INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'237','AO','P','03','NOME FAVORECIDO NAO INFORMADO','','',''})
aAdd(aSEB,{cFilSEB,'237','AP','P','03','DATA LANCAMENTO INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'237','AQ','P','03','TIPO/QUANT.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AR','P','03','VALOR LANCAMENTO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AS','P','03','AVISO FAVORECIDO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AT','P','03','NUM.INSCRICAO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AU','P','03','ENDERECO NAO INFORMADO','','',''})
aAdd(aSEB,{cFilSEB,'237','AV','P','03','NUMERO NAO INFORMADO','','',''})
aAdd(aSEB,{cFilSEB,'237','AW','P','03','CIDADE FAVORECIDO NAO INFORMAD','','',''})
aAdd(aSEB,{cFilSEB,'237','AX','P','03','CEP FAVORECIDO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AY','P','03','SIGLA DO ESTADO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','AZ','P','03','CODIGO NOME BANCO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','BB','P','03','SEU NUMERO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','BD','P','03','CONFIRMACAO PAGAMENTO AGENDADO','','',''})
aAdd(aSEB,{cFilSEB,'237','CA','P','03','COD.BARRAS-BANCO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','CB','P','03','COD.BARRAS-MOEDA INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'237','CC','P','03','COD.BARRAS-DIG.VERIF.INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','CD','P','03','COD.BARRAS-VALOR TITULO INVALI','','',''})
aAdd(aSEB,{cFilSEB,'237','CE','P','03','COD.BARRAS-CAMPO LIVRE INVALID','','',''})
aAdd(aSEB,{cFilSEB,'237','HA','P','03','LOTE NAO ACEITO','','',''})
aAdd(aSEB,{cFilSEB,'237','HB','P','03','INSCR.EMPRESA INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'237','HC','P','03','CONVENIO EMPRESA INEXISTENTE','','',''})
aAdd(aSEB,{cFilSEB,'237','HD','P','03','AG/CONTA INEXISTENTE','','',''})
aAdd(aSEB,{cFilSEB,'237','HE','P','03','TIPO SERVICO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','HF','P','03','CONTA COM SALDO INSUFICIENTE','','',''})
aAdd(aSEB,{cFilSEB,'237','HG','P','03','LOTE FORA DE SEQUENCIA','','',''})
aAdd(aSEB,{cFilSEB,'237','HH','P','03','LOTE SERVICO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','TA','P','03','LOTE NAO ACEITO - TOTAIS DIFER','','',''})
aAdd(aSEB,{cFilSEB,'237','02','R','02','ENTRADA CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','',''})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','02','COD DO REG DETALHE INV'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','03','COD OCORRENCIA INVALID'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','04','OCORR NAO PERMITID CAR'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','05','COD OCORR NAO NUMERICO'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','07','AG / CTA / DIG INVALID'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','08','NOSSO NRO INVALIDO'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','09','NOSSO NRO DUPLICADO'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','10','CARTEIRA INVALIDA'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','13','ID EMISS DO BLOQ INVAL'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','16','DATA DE VENC INVALIDA'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','18','VENC FORA DO PRZ OPERA'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','20','VALOR DO TITULO INVALI'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','21','ESPECIE TITULO INVALID'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','22','ESP NAO PERM P/ CARTEI'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','24','DATA DE EMISS INVALIDA'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','28','COD DE DESC INVALIDO'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','38','PRZ PROTESTO INVALID'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','44','AG CEDENTE NAO PREVIST'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','45','NOME DO SACAD NAO INFO'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','46','TP/NUM INSCR SAC INVAL'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','47','END SACADO NAO INFORMA'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','48','CEP INVALIDO'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','50','CEP IRREG - BCO CORRES'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','63','ENTR P/TIT JA CADASTRA'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','65','LIMITE EXCEDIDO'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','66','NRO AUTORIZ INEXISTENT'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','68','DEB NAO AGEND-ERR REME'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','69','DEB N AGEN-SACAD N AUT'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','70','DEB N AGEN-CEDEN N AUT'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','71','CEDEN N PARTIC DEB AUT'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','72','DEB N AGEN-MOED<> REAL'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','73','DEB N AG-DT VENC INVAL'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','74','DEB N AG-TIT N REG-PED'})
aAdd(aSEB,{cFilSEB,'237','03','R','03','ENTRADA REJEITADA','','75','DEB N AG-TIP INSCR INV'})
aAdd(aSEB,{cFilSEB,'237','06','R','06','LIQUIDACAO NORMAL','','',''})
aAdd(aSEB,{cFilSEB,'237','09','R','06','BAIXADO AUTOM VIA ARQUIVO','','',''})
aAdd(aSEB,{cFilSEB,'237','10','R','06','BAIXADO CONF INSTR DA AGENCIA','','',''})
aAdd(aSEB,{cFilSEB,'237','11','R','11','EM SER (ARQ DE TIT PENDENTES)','','',''})
aAdd(aSEB,{cFilSEB,'237','12','R','12','ABATIMENTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'237','13','R','13','ABATIMENTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'237','14','R','14','VENCIMENTO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'237','15','R','08','LIQUIDACAO EM CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'237','16','R','06','TITULO PAGO EM CHEQUE','','',''})
aAdd(aSEB,{cFilSEB,'237','17','R','06','LIQUID APOS BX / TIT NAO REGIS','','',''})
aAdd(aSEB,{cFilSEB,'237','18','R','14','ACERTO DE DEPOSITARIA','','',''})
aAdd(aSEB,{cFilSEB,'237','19','R','19','CONF RECEB INST DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'237','20','R','21','CONF RECEB INST SUST PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'237','21','R','14','ACERTO CONTROLE DO PARTICIPANT','','',''})
aAdd(aSEB,{cFilSEB,'237','22','R','','TITULO COM PAGTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'237','23','R','19','ENTRADA DO TITULO EM CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'237','24','R','40','ENTR REJEITADA POR CEP IRREGUL','','',''})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','',''})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','04','COD OCORR N PERM CARTE'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','07','AG / CONTA / DIG INVAL'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','08','NOSSO NRO INVALIDO'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','10','CARTEIRA INVALIDA'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','15','CART/AG/CTA/NO NRO INV'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','40','TIT COM ORD PROT EMIT'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','42','COD BXA/DEV TELEBRA IN'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','60','MOV P/ TIT NAO CADASTR'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','77','TRANS P/DSC N PERM CAR'})
aAdd(aSEB,{cFilSEB,'237','27','R','15','BAIXA REJEITADA','','85','TIT COM PAGTO VINCULAD'})
aAdd(aSEB,{cFilSEB,'237','28','R','30','DEB DE TARIFAS / CUSTAS','','',''})
aAdd(aSEB,{cFilSEB,'237','30','R','17','ALT DE OUTROS DADOS REJEITADOS','','',''})
aAdd(aSEB,{cFilSEB,'237','32','R','16','INSTR REJEITADA','','',''})
aAdd(aSEB,{cFilSEB,'237','33','R','14','CONF PEDIDO ALTER OUTROS DADOS','','',''})
aAdd(aSEB,{cFilSEB,'237','34','R','14','RETIRADO DE CART E MANUT CART','','',''})
aAdd(aSEB,{cFilSEB,'237','35','R','14','DESAGEND DO DEB AUTOMATICO','','',''})
aAdd(aSEB,{cFilSEB,'237','40','R','','ESTORNO DE PAGAMENTO','','',''})
aAdd(aSEB,{cFilSEB,'237','55','R','','SUSTADO JUDICIAL','','',''})
aAdd(aSEB,{cFilSEB,'237','68','R','14','ACERTO DOS DADOS RATEIO CREDIT','','',''})
aAdd(aSEB,{cFilSEB,'237','69','R','14','CANC DOS DADOS DO RATEIO','','',''})
aAdd(aSEB,{cFilSEB,'341','01','E','01','REMESSA','','',''})
aAdd(aSEB,{cFilSEB,'341','02','E','02','PEDIDO DE BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'341','04','E','04','CONCESSAO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'341','05','E','05','CANCELAMENTO DE ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'341','06','E','06','ALTERACAO DE VENCIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'341','07','E','07','ALTERACAO DO USO DA EMPRESA','','',''})
aAdd(aSEB,{cFilSEB,'341','08','E','08','ALTERACAO DO SEU NUMERO','','',''})
aAdd(aSEB,{cFilSEB,'341','09','E','09','PROTESTAR','','',''})
aAdd(aSEB,{cFilSEB,'341','10','E','10','NAO PROTESTAR','','',''})
aAdd(aSEB,{cFilSEB,'341','11','E','09','PROTESTO PARA FINS FALIMENTARE','','',''})
aAdd(aSEB,{cFilSEB,'341','18','E','18','SUSTAR PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'341','30','E','','EXCLUSAO DE SACADOR AVALISTA','','',''})
aAdd(aSEB,{cFilSEB,'341','31','E','31','ALTERACAO DE DADOS','','',''})
aAdd(aSEB,{cFilSEB,'341','34','E','34','BAIXA POR SER PG AO CEDENTE','','',''})
aAdd(aSEB,{cFilSEB,'341','35','E','','CANCELAMENTO DE INSTRUCAO','','',''})
aAdd(aSEB,{cFilSEB,'341','37','E','18','ALTERACAO DO VENCIMENTO E SUST','','',''})
aAdd(aSEB,{cFilSEB,'341','38','E','','CEDENTE NAO CONCORDA COM ALEGA','','',''})
aAdd(aSEB,{cFilSEB,'341','47','E','','CEDENTE SOLICITA DISPENSA DE J','','',''})
aAdd(aSEB,{cFilSEB,'341','AE','P','03','DATA PAGAMENTO ALTERADA','','',''})
aAdd(aSEB,{cFilSEB,'341','AH','P','03','NUM SEQ LOTE INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','AJ','P','03','TIPO MOVIMENTO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','AL','P','03','COD BANCO FAVORECIDO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','AM','P','03','AGENCIA FAVORECIDO INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'341','AN','P','03','CONTA CORRENTE FAVORECIDO INVA','','',''})
aAdd(aSEB,{cFilSEB,'341','AO','P','03','NOME FAVORECIDO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','AP','P','03','DATA LANCAMENTO/PGTO INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'341','BC','P','03','NOSSO NUMERO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','BD','P','02','PAGAMENTO AGENDADO','','',''})
aAdd(aSEB,{cFilSEB,'341','BE','P','03','PGTO AGENDADO ALTERADA PARA OP','','',''})
aAdd(aSEB,{cFilSEB,'341','CD','P','03','CNPJ/CPF DIVERGENTE CADASTRADO','','',''})
aAdd(aSEB,{cFilSEB,'341','CE','P','03','PAGAMENTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'341','CI','P','03','CNPJ/CPF INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','CN','P','03','CONTA NAO CADASTRADA','','',''})
aAdd(aSEB,{cFilSEB,'341','DV','P','03','DOC/BLOQUETO DEVOLVIDO BCO FAV','','',''})
aAdd(aSEB,{cFilSEB,'341','EX','P','03','DEVOLUCAO OP NAO SACADA FAVORE','','',''})
aAdd(aSEB,{cFilSEB,'341','IB','P','03','VALOR TITULO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','IC','P','03','VALOR ABATIMENTO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','IE','P','03','VALOR MORA INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','IF','P','03','VALOR MULTA INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','IG','P','03','VALOR DEDUCAO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','IH','P','03','VALOR ACRESCIMO INVALIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','II','P','03','DATA VENCIMENTO INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'341','IM','P','03','TIPO X FORMA NAO COMPATIVEL','','',''})
aAdd(aSEB,{cFilSEB,'341','IP','P','03','DIGITO VERIF CODIGO BARRAS INV','','',''})
aAdd(aSEB,{cFilSEB,'341','IR','P','03','PAGAMENTO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'341','IS','P','03','CONCESSIONARIA NAO CONVENIADA','','',''})
aAdd(aSEB,{cFilSEB,'341','LA','P','03','DATA PGTO UM LOTE ALTERADA','','',''})
aAdd(aSEB,{cFilSEB,'341','LC','P','03','LOTE PGTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'341','NA','P','03','PGTO CANCELADO FALTA AUTORIZAD','','',''})
aAdd(aSEB,{cFilSEB,'341','NR','P','03','OPERACAO NAO REALIZADA','','',''})
aAdd(aSEB,{cFilSEB,'341','RJ','P','03','REGISTRO REJEITADO','','',''})
aAdd(aSEB,{cFilSEB,'341','SS','P','03','PGTO CANCELADO INSUF SALDO','','',''})
aAdd(aSEB,{cFilSEB,'341','TA','P','03','LOTE NAO ACEITO TOTAIS DIFEREN','','',''})
aAdd(aSEB,{cFilSEB,'341','TI','P','03','TITULARIDADE INVALIDA','','',''})
aAdd(aSEB,{cFilSEB,'341','00','R','06','PAGAMENTO EFETUADO','','',''})
aAdd(aSEB,{cFilSEB,'341','02','R','02','ENTRADA CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','03','CEP INVALIDO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','04','SIGLA ESTADO INVALIDA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','05','DATA VENCIMENTO INVALI'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','07','VALOR TITULO INVALIDO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','08','NOME NAO INFORMADO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','09','AGENCIA ENCERRADA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','10','LOGRADOURO NAO INFORMA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','11','CEP NAO NUMERICO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','12','NOME SACADOR NAO INFOR'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','13','CEP INCOMPATIVEL C/EST'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','14','NOSSO NUM. JA REGISTRA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','15','NOSSO NUMERO EM DUPLIC'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','18','DATA DE ENTRADA INVALI'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','19','OCORRENCIA INVALIDA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','21','CARTEIRA NAO ACEITA DE'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','22','CARTEIRA NAO PERMITIDA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','26','AGENCIA/CONTA NAO LIBE'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','27','CNPJ DO CEDENTE INAPTO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','29','CATEGORIA DA CONTA INV'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','30','ENTRADAS BLOQUEADAS, C'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','31','CONTA NAO TEM PERMISSA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','35','IOF MAIOR QUE 5%'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','36','QUANTIDADE DE MOEDA IN'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','37','NAO NUMERICO OU IGUAL'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','42','NOSSO NUMERO FORA DE F'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','52','EMPRESA NAO ACEITA BAN'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','53','EMPRESA NAO ACEITA BAN'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','54','BANCO CORRESPONDENTE -'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','55','CEP NAO PERTENCE A DEP'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','56','VENCTO SUPERIOR A 180'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','57','CEP SO DEPOSITARIA BCO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','60','VALOR DO ABATIMENTO IN'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','61','JUROS DE MORA MAIOR QU'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','63','VALOR DA IMPORTANCIA P'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','64','DATA DE EMISSAO DO TIT'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','65','TAXA INVALIDA (VENDOR)'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','66','INVALIDA/FORA DE PRAZO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','67','VALOR DO TITULO/QUANTI'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','68','CARTEIRA INVALIDA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','69','CARTEIRA INVALIDA PARA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','70','CEDENTE NAO CADASTRADO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','78','DUPLICIDADE DE AGENCIA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','80','QTD CTAS BENEFICIARIAS'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','81','CONTA PARA RATEIO DE C'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','82','DESCONTO/ABATIMENTO NA'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','83','VALOR DO TITULO MENOR'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','84','AGENCIA/CONTA BENEFICI'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','85','AGENCIA/CONTA DO CEDEN'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','86','CODIGO DO TIPO DE VALO'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','87','REGISTRO TIPO 4 SEM IN'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','90','COBRANCA MENSAGEM - NU'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','97','COBRANCA MENSAGEM SEM'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','98','REGISTRO MENSAGEM SEM'})
aAdd(aSEB,{cFilSEB,'341','03','R','03','REGISTRO REJEITADO','01','99','CONTA DE COBRANCA COM'})
aAdd(aSEB,{cFilSEB,'341','04','R','04','ALTERACAO DE DADOS - REENTRADA','','',''})
aAdd(aSEB,{cFilSEB,'341','05','R','05','ALTERACAO DADOS - BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'341','06','R','06','LIQUIDACAO NORMAL','','',''})
aAdd(aSEB,{cFilSEB,'341','07','R','07','LIQUIDACAO PARCIAL - COB. B2B','','',''})
aAdd(aSEB,{cFilSEB,'341','08','R','08','LIQUIDACAO EM CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'341','09','R','09','BAIXA SIMPLES','','',''})
aAdd(aSEB,{cFilSEB,'341','10','R','10','BAIXA POR TER SIDO LIQUIDADO','','',''})
aAdd(aSEB,{cFilSEB,'341','11','R','11','EM SER (SO RETORNO MENSAL)','','',''})
aAdd(aSEB,{cFilSEB,'341','12','R','12','ABATIMENTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','13','R','13','ABATIMENTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'341','14','R','14','VENCIMENTO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','01','CART. NAO NUMERICO'})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','04','NOSSO NUMERO EM DUPLIC'})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','05','SOLICITACAO DE BAIXA P'})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','06','SOLICITACAO DE BAIXA P'})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','07','COBRANCA PRAZO CURTO û'})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','08','SOLICITACAO DE BAIXA P'})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','10','VALOR DO TITULO FAZ PA'})
aAdd(aSEB,{cFilSEB,'341','15','R','15','BAIXAS REJEITADAS','01','11','PAGO ATRAVES DO SISPAG'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','01','INSTRUCAO/OCORRENCIA N'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','03','CONTA NAO TEM PERMISSA'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','06','NOSSO NUMERO IGUAL A Z'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','09','CNPJ/CPF DO SACADOR/AV'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','10','VALOR DO ABATIMENTO IG'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','11','SEGUNDA INSTRUCAO/OCOR'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','14','REGISTRO EM DUPLICIDAD'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','15','CNPJ/CPF INFORMADO SEM'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','19','VALOR DO ABATIMENTO MA'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','20','EXISTE SUSTACAO DE PRO'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','21','TITULO NAO REGISTRADO'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','22','TITULO BAIXADO OU LIQU'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','23','INSTRUCAO NAO ACEITA P'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','24','INSTRUCAO INCOMPATIVEL'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','25','INSTRUCAO INCOMPATIVEL'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','26','INSTRUCAO NAO ACEITA P'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','27','INSTRUCAO NAO ACEITA P'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','28','JA EXISTE UMA MESMA IN'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','29','VALOR LIQUIDO + VALOR'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','30','EXISTE UMA INSTRUCAO D'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','31','EXISTE UMA OCORRENCIA'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','32','DEPOSITARIA DO TITULO'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','33','ALT VENC IGUAL A REGIS'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','34','INSTRUCAO DE EMISSAO D'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','35','SOLICITACAO DE CANCELA'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','36','TITULO SOFRENDO ALTERA'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','37','INSTRUCAO NAO PERMITID'})
aAdd(aSEB,{cFilSEB,'341','16','R','16','INSTRUCOES REJEITADAS','01','38','INSTRUCAO NAO PERMITID'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','02','AG. COBRADORA INVALIDA'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','04','SIGLA DO ESTADO INVALI'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','05','DATA DE VENCIMENTO INV'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','06','VALOR DO TITULO COM OU'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','08','NOME DO SACADO COM O M'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','09','AGENCIA/CONTA INCORRET'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','11','CEP INVALIDO'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','13','SEU NUMERO COM O MESMO'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','16','ABATIMENTO/ALTERACAO D'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','20','ESPECIE INVALIDA'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','21','AGENCIA COBRADORA NAO'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','23','DATA DE EMISSAO DO TIT'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','41','CAMPO ACEITE INVALIDO'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','42','ALTERACAO INVALIDA PAR'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','43','ALTERACAO BLOQUEADA û'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','53','INSTRUCAO COM O MESMO'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','54','DATA VENCIMENTO PARA B'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','55','ALTERACOES IGUAIS PARA'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','56','CNPJ/CPF INVALIDO NAO'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','57','PRAZO DE VENCIMENTO IN'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','60','VALOR DE IOF û ALTERAC'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','61','TITULO JA BAIXADO OU L'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','66','ALTERACAO NAO PERMITID'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','72','ENDERECO INVALIDO û SA'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','73','BAIRRO INVALIDO û SACA'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','74','CIDADE INVALIDA û SACA'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','75','SIGLA ESTADO INVALIDO'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','76','CEP INVALIDO û SACADOR'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','81','ALTERACAO BLOQUEADA û'})
aAdd(aSEB,{cFilSEB,'341','17','R','17','ALTERACAO DE DADOS REJEITADOS','01','87','ALTERACAO BLOQUEADA û'})
aAdd(aSEB,{cFilSEB,'341','18','R','17','COB CONTR INSTR/ALT REJEIT/PEN','','',''})
aAdd(aSEB,{cFilSEB,'341','19','R','19','CONF. RECEB. INSTRUCAO PROTEST','','',''})
aAdd(aSEB,{cFilSEB,'341','20','R','21','CONF. RECEB. INST. SUST. PROTE','','',''})
aAdd(aSEB,{cFilSEB,'341','21','R','21','CONF. RECEB. INSTR. NAO PROTES','','',''})
aAdd(aSEB,{cFilSEB,'341','23','R','23','PROTESTO ENVIADO AO CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'341','24','R','16','INSTRUCAO DE PROTESTO REJEITAD','','',''})
aAdd(aSEB,{cFilSEB,'341','25','R','25','ALEGACAO DO SACADO','','',''})
aAdd(aSEB,{cFilSEB,'341','26','R','26','TARIFA AVISO DE COBRANCA','','',''})
aAdd(aSEB,{cFilSEB,'341','27','R','27','TARIFA DE EXTRATO POSICAO','','',''})
aAdd(aSEB,{cFilSEB,'341','28','R','28','TARIFA DE RELACAO DAS LIQUIDAC','','',''})
aAdd(aSEB,{cFilSEB,'341','29','R','29','TAR. MANUT. TITULOS VENCIDOS','','',''})
aAdd(aSEB,{cFilSEB,'341','30','R','30','DEBITO MENSAL TARIFAS','','',''})
aAdd(aSEB,{cFilSEB,'341','32','R','32','BAIXA POR TER SIDO PROTESTADO','','',''})
aAdd(aSEB,{cFilSEB,'341','33','R','33','CUSTAS DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'341','34','R','34','CUSTAS DE SUSTACAO','','',''})
aAdd(aSEB,{cFilSEB,'341','35','R','35','CUSTAS DE CARTORIO DISTRIB.','','',''})
aAdd(aSEB,{cFilSEB,'341','36','R','35','CUSTAS DE EDITAL','','',''})
aAdd(aSEB,{cFilSEB,'341','37','R','26','TARIFA DE EMISSAO DE BOLETO','','',''})
aAdd(aSEB,{cFilSEB,'341','38','R','26','TARIFA DE INSTRUCAO','','',''})
aAdd(aSEB,{cFilSEB,'341','39','R','26','TARIFA DE OCORRENCIAS','','',''})
aAdd(aSEB,{cFilSEB,'341','40','R','30','TARIFA MENSAL EMISSAO BOLETOS','','',''})
aAdd(aSEB,{cFilSEB,'341','41','R','30','DEBITO MENSAL - EXTRATO','','',''})
aAdd(aSEB,{cFilSEB,'341','42','R','30','DEBITO MENSAL - OUTROS','','',''})
aAdd(aSEB,{cFilSEB,'341','43','R','29','DEB MENSAL TAR-MANUT TIT VENCI','','',''})
aAdd(aSEB,{cFilSEB,'341','44','R','30','DEB MENSAL TAR-OUTRAS OCORRENC','','',''})
aAdd(aSEB,{cFilSEB,'341','45','R','30','DEB MENSAL TAR-PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'341','46','R','34','DEB MENSAL TAR-SUSTACAO PROTES','','',''})
aAdd(aSEB,{cFilSEB,'341','47','R','09','BAIXA COM TRANSF P/COB DESCONT','','',''})
aAdd(aSEB,{cFilSEB,'341','48','R','34','CUSTAS DE SUSTACAO JUDICIAL','','',''})
aAdd(aSEB,{cFilSEB,'341','51','R','30','TAR MENSAL REF ENTR BCOS CORRE','','',''})
aAdd(aSEB,{cFilSEB,'341','52','R','30','DEBITO MENSAL TARIFA - BAIXAS','','',''})
aAdd(aSEB,{cFilSEB,'341','53','R','30','TAR MENSAL BXS BCOS CORRESP CA','','',''})
aAdd(aSEB,{cFilSEB,'341','54','R','30','DEBITO MENSAL TARIFA - LIQUID.','','',''})
aAdd(aSEB,{cFilSEB,'341','55','R','30','TAR MENSAL LIQ BCOS CORRESP CA','','',''})
aAdd(aSEB,{cFilSEB,'341','56','R','30','CUSTAS DE IRREGULARIDADE','','',''})
aAdd(aSEB,{cFilSEB,'341','57','R','03','INSTRUCAO CANCELADA','01','11','CANCELADA'})
aAdd(aSEB,{cFilSEB,'341','59','R','06','BAIXA POR CREDITO EM C/C ATRAV','','',''})
aAdd(aSEB,{cFilSEB,'341','60','R','03','ENTRADA REJEITADA CARNE','','',''})
aAdd(aSEB,{cFilSEB,'341','61','R','27','TARIFA EMISSAO AVISO DE MOVIME','','',''})
aAdd(aSEB,{cFilSEB,'341','62','R','30','DEBITO MENSAL DE TARIFA - AVIS','','',''})
aAdd(aSEB,{cFilSEB,'341','63','R','16','TITULO SUSTADO JUDICIALMENTE','','',''})
aAdd(aSEB,{cFilSEB,'341','64','R','02','ENTRADA CONFIRMADA COM RATEIO','','',''})
aAdd(aSEB,{cFilSEB,'341','69','R','16','CHEQUE DEVOLVIDO','','',''})
aAdd(aSEB,{cFilSEB,'341','71','R','02','ENTRADA REGISTRADA, AGUARDANDO','','',''})
aAdd(aSEB,{cFilSEB,'341','72','R','06','BAIXA POR CREDITO EM C/C ATRAV','','',''})
aAdd(aSEB,{cFilSEB,'341','73','R','02','CONFIRMACAO DE ENTRADA NA COBR','','',''})
aAdd(aSEB,{cFilSEB,'341','76','R','36','CHEQUE COMPENSADO','','',''})
aAdd(aSEB,{cFilSEB,'399','01','E','01','HSBC REMESSA','','',''})
aAdd(aSEB,{cFilSEB,'399','02','E','02','HSBC PEDIDO DE BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'399','04','E','04','HSBC CONCESSAO ABATIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'399','05','E','05','HSBC CANCELAM ABATIMEN CONSEDI','','',''})
aAdd(aSEB,{cFilSEB,'399','06','E','06','HSBC PRORROGACAO VENCIMENTO','','',''})
aAdd(aSEB,{cFilSEB,'399','07','E','07','HSBC ALT.CONTR.PARTICIPANTE','','',''})
aAdd(aSEB,{cFilSEB,'399','08','E','08','HSBC ALTERACAO SEU NUMERO','','',''})
aAdd(aSEB,{cFilSEB,'399','09','E','09','HSBC PROTESTAR','','',''})
aAdd(aSEB,{cFilSEB,'399','10','E','10','SUSTAR INSTRUCAO DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'399','19','P','19','HSBC INSTR.AUTOM.PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'399','37','P','32','HSBC BAIXA TITULO PROTESTADO','','',''})
aAdd(aSEB,{cFilSEB,'399','02','R','02','HSBC ENTRADA CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','01','VALOR DO DESCONTO NAO INFORMADO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','02','AGENCIA INCORRETA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','03','CEP SACADO INCORRETO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','04','CADASTRO DO CEDENTE NAO ACEITA BANCO CORRESPONDENTE'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','05','TIPO MOEDA INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','06','PRAZO DE PROTESTO INDEFINIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','07','DATA DE VENCIMENTO INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','08','NOSSO NUMERO INVALIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','09','TAXA MENSAL DE MORA ACIMA DO PERMITIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','10','TAXA DE MULTA ACIMA DO PERMITIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','11','DATA LIMITE DE DESCONTO INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','12','CEP INVALIDO/INEXISTENCIA DE AG. HSBC'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','13','TAXA DE MULTA INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','14','VALOR DIARIO DE MULTA NA INFORMADO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','15','QTD DIAS APOS VENCIMENTO PARA INCIDENCIA DA MULTA NAO INFORM'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','16','OUTRAS IRREGULARIDADES'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','17','DATA DE INICIO DA MULTA INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','18','NOSSO NUMERO JA EXISTENTE'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','19','VALOR INVALIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','20','AUSENCIA CDP/ENDERECO/CNPJ OU SACADOR AVALISTA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','21','TITULO SEM BORDERO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','22','NUMERO DA CONTA DO CEDENTE NAO CADASTRADO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','24','CONDICAO DE DESCONTO NAO PERMITIDA PARA TITULO EM GARANTIA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','25','UTILIZADA MAIS DE UMA INSTRUCAO DE MULTA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','26','AUSENCIA DO ENDERECO DO SACADO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','27','CEP INVALIDO DO SACADO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','28','AUSENCIA DO CPF/CNPJ DO SACADO EM TITULO COM INSTRUCAO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','29','AGENCIA CEDENTE INFORMADO INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','30','NUMERO DA CONTA DO CEDENTE INVALIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','31','CONTRATO GARANTIA NAO CADASTRADO / INVALIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','32','TIPO DE CARTEIRA INVALIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','33','CONTA CORRENTE DO CEDENTE NAO COMPATIVEL'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','34','FAIXA DE APLICACAO NAO CADASTRADA/INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','35','NOSSO NUMERO INVALIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','36','DATA DE EMISSAO DO TITULO INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','37','VALOR DO TITULO ACIMA DE CINCO MILHOES'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','38','DATA DESCONTA MENOR QUE DATA EMISSAO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','39','ESPECIE INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','40','AUSENCIA NOME SACADOR AVALISTA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','41','DATA DE INICIO MULTA MENOR QUE DATA DE EMISSAO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','42','QUANTIDADE DE MOEDA VARIAVEL INVALIDA'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','43','CONTROLE DO PARTICIPANTE INVALIDO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','44','NOSSO NUMERO DUPLICADO'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','45','TITULO NO ACEITO PARA COMPOR A CARTEIRA DE GARANTIAS'})
aAdd(aSEB,{cFilSEB,'399','03','R','03','HSBC TITULOS REJEITADOS','01','23','INSTRUCAO NAO PERMITIDA'})
aAdd(aSEB,{cFilSEB,'399','06','R','06','HSBC LIQUIDACAO NORMAL','','',''})
aAdd(aSEB,{cFilSEB,'399','07','R','07','HSBC LIQUIDACAO POR CONTA','','',''})
aAdd(aSEB,{cFilSEB,'399','09','R','09','HSBC BAIXA AUTOMATICA','','',''})
aAdd(aSEB,{cFilSEB,'399','10','R','10','HSBC BAIXADO CONF.INSTR.','','',''})
aAdd(aSEB,{cFilSEB,'399','11','R','11','HSBC TIT. EM SER','','',''})
aAdd(aSEB,{cFilSEB,'399','12','R','12','HSBC ABATIMENTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'399','13','R','13','HSBC ABATIMENTO CANCELADO','','',''})
aAdd(aSEB,{cFilSEB,'399','14','R','14','HSBC VENCTO. PRORROGADO','','',''})
aAdd(aSEB,{cFilSEB,'399','15','R','08','LIQUIDACAO EM CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'399','17','R','23','ENTREGUE EM CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'399','18','R','19','INSTRUCAO DE PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'399','23','R','21','HSBC CANCELAMENTO PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'399','31','R','36','HSBC LIQ NORMAL CH/COMP/...','','',''})
aAdd(aSEB,{cFilSEB,'399','32','R','37','HSBC LIQ CARTORIO  EM CHEQUE','','',''})
aAdd(aSEB,{cFilSEB,'399','33','R','38','HSBC LIQUID POR CONTA EM CHEQU','','',''})
aAdd(aSEB,{cFilSEB,'399','37','R','32','HSBC BAIXA TITULO PROTESTADO','','',''})
aAdd(aSEB,{cFilSEB,'399','39','R','32','HSBC BAIXA TITULO PROTESTADO','','',''})
aAdd(aSEB,{cFilSEB,'399','69','R','35','HSBC CUSTAS DE CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'745','01','E','01','REMESSA','','',''})
aAdd(aSEB,{cFilSEB,'745','04','E','04','ABATIMENTO','','','ABATIMENTO'})
aAdd(aSEB,{cFilSEB,'745','06','E','06','ALTERACAO DE VENCIMENTO','','','ALTERACAO DE VENCIMENTO'})
aAdd(aSEB,{cFilSEB,'745','09','E','09','PROTESTO IMEDIATO','','',''})
aAdd(aSEB,{cFilSEB,'745','11','E','11','SUSTAR PROTESTO','11','11',''})
aAdd(aSEB,{cFilSEB,'745','02','R','02','ENTRADA CONFIRMADA','','',''})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','09','NOSSO NUMERO DUPLICADO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','11','FORMA DE CADASTRO DO TITULO INVALIDO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','15','CARACTERISTICA DE COBRANCA INCOMPLETA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','16','ID. REGISTRO DE DADOS DIFERENTE DE 1'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','18','VENCIMENTO FORA DO PRAZO DE OPERACAO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','19','REJEITADO POR PROCESSO DE CREDITO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','22','NUMERO BANCARIO INVALIDO (POS.63)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','23','NOSSO NUMERO JA VALIDADO ANTERIORMENTE'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','24','CODIGO DE CARTEIRABINVALIDO (POS.108)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','25','ID. OCORRENCIA INVALIDO (POS.109)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','26','SEU NUMERO INVALIDO (POS.111)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','27','DATA DE VENCIMENTO INVALIDA (POS 121)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','28','VALOR DO TITULO INVALIDO (POS.127)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','29','BANCO COBRADOR INVALIDO (POS.140)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','30','DESCONTO A CONCEDER NAO CONFERE'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','31','TIPO DE EMISSAO INVALIDA (POS.148)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','32','CODIGO DE ACEITE DIFERENTE DE N (POS.150)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','33','DATA DE EMISSAO INVALIDA (POS.151)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','34','COD. INSTRUCAO INVALIDO (POS.157)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','38','PRAZO PARA PROTESTO INVALIDO (TITULO A VENCER)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','39','PEDIDO DE PROTESTO NAO PERMITIDO PARA O TITULO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','41','TIPO OU N. INSCRICAO SACADA INVALIDA (POS.219)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','43','FALTA NOME SACADO (POS.235)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','44','FALTA ENDERECO DO SACADO (POS.275)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','46','CEP INVALIDO OU PRACA NAO COBERTA (POS.275)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','47','FALTA CIDADE DO SACADO (POS.335)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','48','FALTA SIGLA DA UF DO SACADO (POS.350)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','49','SIGLA UF INCOMPATIVEL COM O CEP'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','50','NUMERO DE SEQ. DE DADOS INVALIDA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','52','ID. DE TRAILLER DIFERENTE DE 9'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','56','PORTFOLIO DESTINO INEXISTENTE'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','57','CARTEIRA INCOMPATIVEL (POS.108)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','58','DIAS DE INSTRUCAO INVALIDOS (POS.159)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','62','VALOR DO DESCONTO/ IOF MAIOR QUE O VALOR DO TITULO OU ZERADO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','63','DATA DO DESCONTO INVALIDA NA INCLUSAO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','68','ALTERACAO INVALIDA (TITULO CAUCIONADO)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','69','DATA DESCONTO INVALIDA NA ALTERACAO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','71','ALTERACAO PARA TITULO NAO CADASTRADO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','74','ALTERACAO PARA TITULO JA BAIXADO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','75','ALTERACAO PARA TITULO JA PAGO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','76','INSTRUCAO PARA PROTESTO DE TITULO JA EM CARTORIO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','78','ALTERACAO DE VENCIMENTO INVALIDA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','79','ALTERACAO PARA DESCONTO POR ANTECIPACAO INVALIDA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','80','DATA DE INSTRUCAO DE DESCONTO INVALIDA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','81','INCLUSAO DE TITULO JA CADASTRADO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','84','CONTA INFORMADA INVALIDA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','86','ENDERECO DO SACADO NA WEB INVALIDO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','89','TIPO DE MOEDA INVALIDA (POS.394)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','90','PRORROGACAO NAO PERMITIDA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','91','DATA PARA PGTO. SEM JUROS INVALIDA (POS.386)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','92','PEDIDO SUSTACAO P/ TITULO S/ INSTRUCAO PROTESTO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','93','ALTERACAO PARA TITULO JA PROTESTADO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','94','ABATIMENTO MAIOR QUE O VALOR LIQUIDO (POS.206)'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','95','VENCIMENTO NAO INFORMADO NA ALTERACAO'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','96','ALTERACAO COM VENCIMENTO MENOR QUE A ATUAL'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','97','FALTA DATA DE DESCONTO EM ALTERACAO DESTA DATA'})
aAdd(aSEB,{cFilSEB,'745','03','R','03','TRANSACAO REJEITADA','01','99','INSTRUCAO DE PROTESTO NAO EFETIVADA FALTA DE CARTA DE PROV.'})
aAdd(aSEB,{cFilSEB,'745','06','R','06','LIQUIDACAO/PAGAMENTO','','',''})
aAdd(aSEB,{cFilSEB,'745','07','R','04','DESCONTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'745','10','R','09','BAIXA','09','09','COMANDADA PELO BANCO'})
aAdd(aSEB,{cFilSEB,'745','10','R','09','BAIXA','10','10','COMANDADA CLIENTE/CNAB'})
aAdd(aSEB,{cFilSEB,'745','10','R','09','BAIXA','11','11','COMANDADA CLIENTE ON-LINE'})
aAdd(aSEB,{cFilSEB,'745','10','R','09','BAIXA','12','12','DECURSO DE PRAZO CLIENTE'})
aAdd(aSEB,{cFilSEB,'745','10','R','09','BAIXA','13','13','DECURSO DE PRAZO BANCO'})
aAdd(aSEB,{cFilSEB,'745','10','R','09','BAIXA','14','14','PROTESTADO'})
aAdd(aSEB,{cFilSEB,'745','11','R','11','EM SER (A VENCER)','','',''})
aAdd(aSEB,{cFilSEB,'745','12','R','12','ABATIMENTO CONCEDIDO','','',''})
aAdd(aSEB,{cFilSEB,'745','14','R','14','VENCIMENTO ALTERADO','','',''})
aAdd(aSEB,{cFilSEB,'745','15','R','08','PAGO EM CARTORIO','08','08','EM CARTORIO'})
aAdd(aSEB,{cFilSEB,'745','17','R','10','LIQUIDACAO APOS BAIXA','','',''})
aAdd(aSEB,{cFilSEB,'745','17','R','10','LIQUIDACAO APOS BAIXA','02','02','POR CONTA'})
aAdd(aSEB,{cFilSEB,'745','17','R','10','LIQUIDACAO APOS BAIXA','03','03','NO PROPRIO BANCO'})
aAdd(aSEB,{cFilSEB,'745','17','R','10','LIQUIDACAO APOS BAIXA','04','04','COMPENSACAO ELETRONICA (CEL)'})
aAdd(aSEB,{cFilSEB,'745','17','R','10','LIQUIDACAO APOS BAIXA','05','05','COMPENSACAO CONVENCIONAL'})
aAdd(aSEB,{cFilSEB,'745','17','R','10','LIQUIDACAO APOS BAIXA','07','07','APOS FERIADO LOCAL'})
aAdd(aSEB,{cFilSEB,'745','19','R','19','RECEBIMENTO INSTR.PROTESTO.','','',''})
aAdd(aSEB,{cFilSEB,'745','20','R','20','SUSTENTACAO PROTESTO','','',''})
aAdd(aSEB,{cFilSEB,'745','23','R','23','ENVIADO AO CARTORIO','','',''})
aAdd(aSEB,{cFilSEB,'745','34','R','20','TITULO RETIRADO DE CARTORIO','','',''})


DbSelectArea("SEB")
SEB->(DbSetOrder(1)) //EB_FILIAL+EB_BANCO+EB_REFBAN+EB_TIPO+EB_MOTBAN
SEB->(DbGoTop())
If SEB->(EOF()) 
	For nI := 1 To Len(aSEB)
		If !SEB->(DbSeek(PadR(aSEB[nI,1],nTamFil)+PadR(aSEB[nI,2],nTamBco)+PadR(aSEB[nI,3],nTamRefb)+PadR(aSEB[nI,4],nTamTipo)))
			SEB->(RecLock("SEB",.T.))
			For nJ:=1 to Len(aEstrut)
				If SEB->(FieldPos(aEstrut[nJ]))> 0
					SEB->(FieldPut(FieldPos(aEstrut[nJ]),aSEB[nI,nJ]))
				EndIf
			Next nJ
			SEB->(MsUnlock()) 
		EndIf
	Next nI
EndIf
SEB->(RestArea(aArea))
Return



//---------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc} FinaAtuSEJ
Função para popular tabela SEJ na inicialização do SIGAFIN
Facilitador para uso do CNAB

@sample FinaAtuSEJ()
@author Mauricio Pequim Jr
@since 17/05/13
@version 1.0

/*/
//---------------------------------------------------------------------------------------------------------
Static Function FinaAtuSEJ()
Local nI		:= 0
Local nJ		:= 0
Local aEstrut	:= {}
Local aSEJ		:= {}
Local aArea		:= SEJ->(GetArea()) 
Local cFilSEJ	:= xFilial("SEJ")
Local nTamFil	:= TamSx3("EJ_FILIAL")[1]
Local nTamBco	:= TamSx3("EJ_BANCO")[1]
Local nTamOcor	:= TamSx3("EJ_OCORBCO")[1]

aEstrut := {"EJ_FILIAL","EJ_BANCO","EJ_OCORBCO","EJ_OCORSIS","EJ_DESC","EJ_DEBCRE"}

aAdd(aSEJ,{cFilSEJ,'001','101','CHQ','CHEQUES','D'})
aAdd(aSEJ,{cFilSEJ,'001','102','ENC','ENCARGOS','D'})
aAdd(aSEJ,{cFilSEJ,'001','103','EST','ESTORNOS','D'})
aAdd(aSEJ,{cFilSEJ,'001','104','LAV','LANCAMENTOS AVISADOS','D'})
aAdd(aSEJ,{cFilSEJ,'001','105','ENC','TARIFAS','D'})
aAdd(aSEJ,{cFilSEJ,'001','106','LAV','APLICACAO','D'})
aAdd(aSEJ,{cFilSEJ,'001','107','LAV','EMPREST / FINANCIAM','D'})
aAdd(aSEJ,{cFilSEJ,'001','108','LAV','CAMBIO','D'})
aAdd(aSEJ,{cFilSEJ,'001','109','ENC','CPMF','D'})
aAdd(aSEJ,{cFilSEJ,'001','110','ENC','IOF','D'})
aAdd(aSEJ,{cFilSEJ,'001','111','ENC','IMPOSTO DE RENDA','D'})
aAdd(aSEJ,{cFilSEJ,'001','112','COB','PAGAM FORNECEDORES','D'})
aAdd(aSEJ,{cFilSEJ,'001','113','COB','PAGAM FUNCIONARIOS','D'})
aAdd(aSEJ,{cFilSEJ,'001','114','COB','SAQUE ELETRONICO','D'})
aAdd(aSEJ,{cFilSEJ,'001','115','LAV','ACOES','D'})
aAdd(aSEJ,{cFilSEJ,'001','116','LAV','SEGUROS','D'})
aAdd(aSEJ,{cFilSEJ,'001','117','LAV','TRANSF ENTRE CONTAS','D'})
aAdd(aSEJ,{cFilSEJ,'001','118','EST','DEVOL DA COMPENSACAO','D'})
aAdd(aSEJ,{cFilSEJ,'001','119','DEV','DEVOLUCAO DE CHEQUES','D'})
aAdd(aSEJ,{cFilSEJ,'001','120','LAV','TRANSF INTERBANCARIA','D'})
aAdd(aSEJ,{cFilSEJ,'001','121','COB','DESCONTO DE DUPLICAT','D'})
aAdd(aSEJ,{cFilSEJ,'001','122','LAV','OC/AEROPS','D'})
aAdd(aSEJ,{cFilSEJ,'001','201','DEP','DEPOSITOS','C'})
aAdd(aSEJ,{cFilSEJ,'001','202','COB','COBRANCA','C'})
aAdd(aSEJ,{cFilSEJ,'001','203','DEV','DEVOLUCAO DE CHEQUES','C'})
aAdd(aSEJ,{cFilSEJ,'001','204','EST','ESTORNOS','C'})
aAdd(aSEJ,{cFilSEJ,'001','205','LAV','LANCAMENTOS AVISADOS','C'})
aAdd(aSEJ,{cFilSEJ,'001','206','LAV','RESGATE DE APLICACOE','C'})
aAdd(aSEJ,{cFilSEJ,'001','207','LAV','EMPRESTIMO / FINANCI','C'})
aAdd(aSEJ,{cFilSEJ,'001','208','LAV','CAMBIO','C'})
aAdd(aSEJ,{cFilSEJ,'001','209','DEP','TRANSF INTERBANCARIA','C'})
aAdd(aSEJ,{cFilSEJ,'001','210','LAV','ACOES','C'})
aAdd(aSEJ,{cFilSEJ,'001','211','LAV','DIVIDENDOS','C'})
aAdd(aSEJ,{cFilSEJ,'001','212','LAV','SEGURO','C'})
aAdd(aSEJ,{cFilSEJ,'001','213','DEP','TRANSF ENTRE CONTAS','C'})
aAdd(aSEJ,{cFilSEJ,'001','214','DEP','DEPOSITOS ESPECIAIS','C'})
aAdd(aSEJ,{cFilSEJ,'001','215','EST','DEVOLUCAO COMPENSACA','C'})
aAdd(aSEJ,{cFilSEJ,'001','216','DEP','OCT','C'})
aAdd(aSEJ,{cFilSEJ,'237','101','CHQ','CHEQUES','D'})
aAdd(aSEJ,{cFilSEJ,'237','102','ENC','ENCARGOS','D'})
aAdd(aSEJ,{cFilSEJ,'237','103','EST','ESTORNOS','D'})
aAdd(aSEJ,{cFilSEJ,'237','104','LAV','LANCAMENTO AVISADO','D'})
aAdd(aSEJ,{cFilSEJ,'237','105','ENC','TARIFAS','D'})
aAdd(aSEJ,{cFilSEJ,'237','106','LAV','APLICACAO','D'})
aAdd(aSEJ,{cFilSEJ,'237','107','LAV','EMPRESTIMO/FINANCIAM','D'})
aAdd(aSEJ,{cFilSEJ,'237','108','LAV','CAMBIO','D'})
aAdd(aSEJ,{cFilSEJ,'237','109','ENC','CPMF','D'})
aAdd(aSEJ,{cFilSEJ,'237','110','ENC','IOF','D'})
aAdd(aSEJ,{cFilSEJ,'237','111','ENC','IMPOSTO DE RENDA','D'})
aAdd(aSEJ,{cFilSEJ,'237','112','COB','PAGAMENTO FORNECEDOR','D'})
aAdd(aSEJ,{cFilSEJ,'237','113','LAV','PAGAMENTOS FUNCIONAR','D'})
aAdd(aSEJ,{cFilSEJ,'237','114','LAV','SAQUE ELETRONICO','D'})
aAdd(aSEJ,{cFilSEJ,'237','115','LAV','ACOES','D'})
aAdd(aSEJ,{cFilSEJ,'237','117','LAV','TRANSF ENTRE CONTAS','D'})
aAdd(aSEJ,{cFilSEJ,'237','118','DEV','DEVOLUCAO COMPENSACA','D'})
aAdd(aSEJ,{cFilSEJ,'237','119','DEV','DEVOLUCAO CHEQUES','D'})
aAdd(aSEJ,{cFilSEJ,'237','120','LAV','TRANSF INTERBANC DOC','D'})
aAdd(aSEJ,{cFilSEJ,'237','121','LAV','ANTECIPACAO A FORNEC','D'})
aAdd(aSEJ,{cFilSEJ,'237','122','LAV','OC / AEROPS','D'})
aAdd(aSEJ,{cFilSEJ,'237','201','DEP','DEPOSITOS','C'})
aAdd(aSEJ,{cFilSEJ,'237','202','COB','LIQUIDO DE COBRANCA','C'})
aAdd(aSEJ,{cFilSEJ,'237','203','DEV','DEVOLUCAO CHEQUES','C'})
aAdd(aSEJ,{cFilSEJ,'237','204','EST','ESTORNOS','C'})
aAdd(aSEJ,{cFilSEJ,'237','205','LAV','LANCAMENTO AVISADO','C'})
aAdd(aSEJ,{cFilSEJ,'237','206','LAV','RESGATE / APLICACAO','C'})
aAdd(aSEJ,{cFilSEJ,'237','207','LAV','EMPRESTIMO/FINANCIAM','C'})
aAdd(aSEJ,{cFilSEJ,'237','208','LAV','CAMBIO','C'})
aAdd(aSEJ,{cFilSEJ,'237','209','LAV','TRANSF INTERBANC DOC','C'})
aAdd(aSEJ,{cFilSEJ,'237','210','LAV','ACOES','C'})
aAdd(aSEJ,{cFilSEJ,'237','211','LAV','DIVIDENDOS','C'})
aAdd(aSEJ,{cFilSEJ,'237','212','LAV','SEGUROS','C'})
aAdd(aSEJ,{cFilSEJ,'237','213','LAV','TRANFER.ENTRE CONTAS','C'})
aAdd(aSEJ,{cFilSEJ,'237','214','DEP','DEPOSITO ESPECIAIS','C'})
aAdd(aSEJ,{cFilSEJ,'237','215','DEV','DEVOLUCAO COMPENSACA','C'})
aAdd(aSEJ,{cFilSEJ,'237','216','LAV','OCT','C'})
aAdd(aSEJ,{cFilSEJ,'237','217','LAV','PAGAMENTO FORNECEDOR','C'})
aAdd(aSEJ,{cFilSEJ,'237','218','LAV','PAGAMENTO DIVERSOS','C'})
aAdd(aSEJ,{cFilSEJ,'237','219','LAV','PAGAMENTOS SALARIOS','C'})
aAdd(aSEJ,{cFilSEJ,'341','101','CHQ','CHEQUES','D'})
aAdd(aSEJ,{cFilSEJ,'341','102','ENC','ENCARGOS','D'})
aAdd(aSEJ,{cFilSEJ,'341','103','EST','ESTORNOS','D'})
aAdd(aSEJ,{cFilSEJ,'341','104','LAV','LANCAMENTOS AVISADOS','D'})
aAdd(aSEJ,{cFilSEJ,'341','105','ENC','TARIFAS','D'})
aAdd(aSEJ,{cFilSEJ,'341','106','LAV','APLICACAO','D'})
aAdd(aSEJ,{cFilSEJ,'341','107','LAV','EMPREST / FINANCIAM','D'})
aAdd(aSEJ,{cFilSEJ,'341','108','LAV','CAMBIO','D'})
aAdd(aSEJ,{cFilSEJ,'341','109','ENC','CPMF','D'})
aAdd(aSEJ,{cFilSEJ,'341','110','ENC','IOF','D'})
aAdd(aSEJ,{cFilSEJ,'341','111','ENC','IMPOSTO DE RENDA','D'})
aAdd(aSEJ,{cFilSEJ,'341','112','COB','PAGAM FORNECEDORES','D'})
aAdd(aSEJ,{cFilSEJ,'341','113','COB','PAGAM FUNCIONARIOS','D'})
aAdd(aSEJ,{cFilSEJ,'341','114','COB','SAQUE ELETRONICO','D'})
aAdd(aSEJ,{cFilSEJ,'341','115','LAV','ACOES','D'})
aAdd(aSEJ,{cFilSEJ,'341','116','LAV','SEGUROS','D'})
aAdd(aSEJ,{cFilSEJ,'341','117','LAV','TRANSF ENTRE CONTAS','D'})
aAdd(aSEJ,{cFilSEJ,'341','118','EST','DEVOL DA COMPENSACAO','D'})
aAdd(aSEJ,{cFilSEJ,'341','119','DEV','DEVOLUCAO DE CHEQUES','D'})
aAdd(aSEJ,{cFilSEJ,'341','120','LAV','TRANSF INTERBANCARIA','D'})
aAdd(aSEJ,{cFilSEJ,'341','121','COB','DESCONTO DE DUPLICAT','D'})
aAdd(aSEJ,{cFilSEJ,'341','122','LAV','OC/AEROPS','D'})
aAdd(aSEJ,{cFilSEJ,'341','201','DEP','DEPOSITOS','C'})
aAdd(aSEJ,{cFilSEJ,'341','202','COB','COBRANCA','C'})
aAdd(aSEJ,{cFilSEJ,'341','203','DEV','DEVOLUCAO DE CHEQUES','C'})
aAdd(aSEJ,{cFilSEJ,'341','204','EST','ESTORNOS','C'})
aAdd(aSEJ,{cFilSEJ,'341','205','LAV','LANCAMENTOS AVISADOS','C'})
aAdd(aSEJ,{cFilSEJ,'341','206','LAV','RESGATE DE APLICACOE','C'})
aAdd(aSEJ,{cFilSEJ,'341','207','LAV','EMPRESTIMO / FINANCI','C'})
aAdd(aSEJ,{cFilSEJ,'341','208','LAV','CAMBIO','C'})
aAdd(aSEJ,{cFilSEJ,'341','209','DEP','TRANSF INTERBANCARIA','C'})
aAdd(aSEJ,{cFilSEJ,'341','210','LAV','ACOES','C'})
aAdd(aSEJ,{cFilSEJ,'341','211','LAV','DIVIDENDOS','C'})
aAdd(aSEJ,{cFilSEJ,'341','212','LAV','SEGURO','C'})
aAdd(aSEJ,{cFilSEJ,'341','213','DEP','TRANSF ENTRE CONTAS','C'})
aAdd(aSEJ,{cFilSEJ,'341','214','DEP','DEPOSITOS ESPECIAIS','C'})
aAdd(aSEJ,{cFilSEJ,'341','215','EST','DEVOLUCAO COMPENSACA','C'})
aAdd(aSEJ,{cFilSEJ,'341','216','DEP','OCT','C'})

		
DbSelectArea("SEJ")
SEJ->(DbSetOrder(1)) //EJ_FILIAL+EJ_BANCO+EJ_OCORBCO
SEJ->(DbGoTop())
If SEJ->(EOF()) 
	For nI := 1 To Len(aSEJ)
		If !SEJ->(DbSeek(PadR(aSEJ[nI,1],nTamFil)+PadR(aSEJ[nI,2],nTamBco)+PadR(aSEJ[nI,3],nTamOcor)))
			SEJ->(RecLock("SEJ",.T.))
			For nJ:=1 to Len(aEstrut)
				If SEJ->(FieldPos(aEstrut[nJ]))> 0
					SEJ->(FieldPut(FieldPos(aEstrut[nJ]),aSEJ[nI,nJ]))
				EndIf
			Next nJ
			SEJ->(MsUnlock()) 
		EndIf
	Next nI
EndIf
SEJ->(RestArea(aArea))
Return

