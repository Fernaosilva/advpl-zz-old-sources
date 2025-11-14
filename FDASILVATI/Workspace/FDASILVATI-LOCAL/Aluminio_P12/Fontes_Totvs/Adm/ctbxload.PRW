
#Include "Protheus.ch"
#Include "Ctbxload.ch"
Static lFWCodFil := FindFunction("FWCodFil")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBLoad   ºAutor  ³ALvaro Camillo Neto º Data ³  26/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função de carregamento das configuracoes módulo CTB        º±±
±±º          ³ executada na primeira vez que o usuário entra no módulo    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBLoad()
Local lRet	:= .T.

MsgRun(OemToAnsi(STR0001),OemToAnsi(STR0002),{|| CtbTabelas() }) // "Carregando as configurações do Módulo Contabilidade Gerencial" ## "Aguarde"

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbTabelas ºAutor  ³Alvaro Camillo Neto º Data ³  01/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o carregamento das tabelas auxiliares CTB           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbTabelas()
Local aArea := GetArea()

// Carrega a tabela CVJ
If AliasInDic("CVJ")
	If FindFunction("CTBAtuCVJ")
		CTBAtuCVJ( xFilial("CVJ") , .F. ) // Fonte CTB.PRW
	EndIf
EndIf

// Carrega a tabela CVG
If AliasInDic("CVG")
	If FindFunction("ChkCVA")
		ChkCVA() //FONTE CTBA080A
	EndIf
EndIf

// Carrega a tabela CVA
If AliasInDic("CVA")
	If FindFunction("CTBAtuCVG")
		CTBAtuCVG( xFilial("CVG") , .F. ) // Fonte CTB.PRW
	EndIf
EndIf

// Carrega a tabela CW0
If AliasInDic("CW0") .And. FindFunction("CW0Load") 
	CW0Load()
EndIf

// Carrega a tabela CW0
If FindFunction("CtLPCW0Tab") .And. CtLPCW0Tab()
	CW0LPLoad()
EndIf

If AliasInDic("CV0") .And. FindFunction("CtbIncCV0")  
	CtbIncCV0() // Fonte CTB050
EndIf

If AliasInDic("CT0") .And. FindFunction("CtbIncCT0")
	CtbIncCT0() // Fonte CTB0005
ENdIf

If AliasInDic("CT5") .And. FindFunction("CtbAjusCT5")
	CtbAjusCT5() // Fonte CTBA080
ENdIf

// Ajuste pontual do SXB em função de problemas na ferramenta ATUSX
// Deverá ser removido deste ponto após normalizacao da ferramenta
CTBAtuSX5()
CTBAtuSXB()
CTBAtuX3F3()
CtbAjHelp()

CTBAtuSX1()

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CW0Load  ºAutor  ³Alvaro Camillo Neto º Data ³  11/19/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcção que realiza a carga da tabela de dados auxiliares   º±±
±±º          ³CTB                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CW0Load()
Local aDados 	:= {}
Local aArea		:= GetArea()
Local nX		:= 0
Local lSeqCorr 	:= ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor("CT2/CT5/CTK") )
Local cSegofi  	:= GetMv( "MV_SEGOFI" , .F. , "0" )
Local aLivros	  := {} 
Local cFilX		:= cFilAnt
Local aSM0 		:= Iif( FindFunction( "AdmAbreSM0" ) , AdmAbreSM0() , {} )
Local nContFil	:= 0
Local cFilProc	:= NIL // Variavel de controle 

dbSelectArea("CW0")
CW0->( dbSetOrder( 1 ) ) // CW0_FILIAL + CW0_TABELA + CW0_CHAVE

If cPaisLoc == "PER"
	aAdd(aDados, {"00","P1",STR0113,STR0113,STR0113,STR0113,STR0113})//Peru: Livros Contábeis pré-cadastrados 
	aAdd(aDados, {'P1','05',STR0003,STR0003,STR0003,STR0003,STR0003})//'LIVRO DIARIO'
	aAdd(aDados, {'P1','5A',STR0004,STR0004,STR0004,STR0004,STR0004})//'LIVRO DIARIO DE  FORMATO SIMPLIFICADO'
	aAdd(aDados, {'P1','06',STR0005,STR0005,STR0005,STR0005,STR0005})//'LIVRO MAIOR'
	aAdd(aDados, {'P1','07',STR0006,STR0006,STR0006,STR0006,STR0006})//'REGISTRO DE ATIVOS FIXOS'
	aAdd(aDados, {'P1','08',STR0007,STR0007,STR0007,STR0007,STR0007})//'REGISTRO DE COMPRAS'
	aAdd(aDados, {'P1','09',STR0008,STR0008,STR0008,STR0008,STR0008})//'REGISTRO DE CONSIGNACOES'
	aAdd(aDados, {'P1','10',STR0009,STR0009,STR0009,STR0009,STR0009})//'REGISTRO DE CUSTOS'
	aAdd(aDados, {'P1','11',STR0010,STR0010,STR0010,STR0010,STR0010})//'REGISTRO DE HÓSPEDES'
	aAdd(aDados, {'P1','12',STR0011,STR0011,STR0011,STR0011,STR0011})//'REGISTRO DE INVENTARIO PERMANENTE EM UNIDADES FÍSICAS'
	aAdd(aDados, {'P1','13',STR0012,STR0012,STR0012,STR0012,STR0012})//'REGISTRO DE INVENTARIO PERMANENTE VALORIZADO'
	aAdd(aDados, {'P1','14',STR0013,STR0013,STR0013,STR0013,STR0013})//'REGISTRO DE VENDAS E ENTRADA'
	aAdd(aDados, {'P1','15',STR0014,STR0014,STR0014,STR0014,STR0014})//'REGISTRO DE VENTAS E ENTRADA - ARTIGO 23° RESOLUCAO DE SUPERINTENDENCIA N° 266-2004/SUNAT'
	aAdd(aDados, {'P1','16',STR0015,STR0015,STR0015,STR0015,STR0015})//'REGISTRO DE REGIME DE PERCEPCOES'
	aAdd(aDados, {'P1','17',STR0016,STR0016,STR0016,STR0016,STR0016})//'REGISTRO DE REGIME DE RETENCAO'
	aAdd(aDados, {'P1','18',STR0017,STR0017,STR0017,STR0017,STR0017})//'REGISTRO DE RETENCOES ARTIGO 77-DA LEI DE IMPOSTO DE RENDA'
	aAdd(aDados, {'P1','19',STR0018,STR0018,STR0018,STR0018,STR0018})//'REGISTRO IVAP'
	aAdd(aDados, {'P1','20',STR0019,STR0019,STR0019,STR0019,STR0019})//'REGISTRO(S) AUXILIAR(ES) DE AQUISICOES - ARTIGO 8° RESOLUCAO DA SUPERINTENDENCIA N° 022-98/SUNAT'
	aAdd(aDados, {'P1','21',STR0020,STR0020,STR0020,STR0020,STR0020})//'REGISTRO(S) AUXILIAR(ES) DE AQUISICOES - INCISO A) PRIMEIRO PÁRAGRAFO ARTIGO 5° RESOLUCÃO DE SUPERINTENDENCIA N° 021-99/SUNAT'
	aAdd(aDados, {'P1','22',STR0021,STR0021,STR0021,STR0021,STR0021})//'REGISTRO(S) AUXILIAR(ES) DE AQUISICÕES - INCISO A) PRIMEIRO PÁRAGRAFO ARTIGO 5° RESOLUCAODE SUPERINTENDENCIA N° 142-2001/SUNAT'
	aAdd(aDados, {'P1','23',STR0022,STR0022,STR0022,STR0022,STR0022})//'REGISTRO(S) AUXILIAR(ES) DE AQUISICÕES - INCISO C) PRIMEIRO PÁRAGRAFO ARTIGO 5° RESOLUCAODE SUPERINTENDENCIA N° 256-2004/SUNAT'
	aAdd(aDados, {'P1','24',STR0023,STR0023,STR0023,STR0023,STR0023})//'REGISTRO(S) AUXILIAR(ES) DE AQUISICÕES - INCISO A) PRIMEIRO PÁRAGRAFO ARTIGO 5° RESOLUCAODE SUPERINTENDENCIA N° 257-2004/SUNAT'
	aAdd(aDados, {'P1','25',STR0024,STR0024,STR0024,STR0024,STR0024})//'REGISTRO(S) AUXILIAR(ES)  DE AQUISICÕES - INCISO C) PRIMEIRO PÁRAGRAFO ARTIGO 5° RESOLUCAO DE SUPERINTENDENCIA N° 258-2004/SUNAT'
	aAdd(aDados, {'P1','26',STR0025,STR0025,STR0025,STR0025,STR0025})//'REGISTRO(S) AUXILIAR(ES)  DE AQUISICÕES - INCISO A) PRIMEIRO PÁRAGRAFO ARTIGO 5° RESOLUCAO DE SUPERINTENDENCIA N° 259-2004/SUNAT'
	aAdd(aDados, {'P1','27',STR0026,STR0026,STR0026,STR0026,STR0026})//'LIVRO DE ATAS DA EMPRESA INDIVIDUAL DE RESPONSABILIDADE LIMITADA'
	aAdd(aDados, {'P1','28',STR0027,STR0027,STR0027,STR0027,STR0027})//'LIVRO DE ATAS DA JUNTA GERAL DE ACIONISTAS'
	aAdd(aDados, {'P1','29',STR0028,STR0028,STR0028,STR0028,STR0028})//'LIVRO DE ATAS DO DIRETORIO'
	aAdd(aDados, {'P1','30',STR0029,STR0029,STR0029,STR0029,STR0029})//'LIVRO DE MATRÍCULA DE ACOES'
	aAdd(aDados, {'P1','31',STR0030,STR0030,STR0030,STR0030,STR0030})//'LIVRO DE PLANILHAS'
	
	aAdd(aDados, {"00","P2",STR0031,STR0031,STR0031,STR0031,STR0031}) //Peru: Livros Contábeis x Processos  
	aAdd(aDados, {'P2','07',"010/020/030/040/050/060/070/080/090","010/020/030/040/050/060/070/080/090","010/020/030/040/050/060/070/080/090","010/020/030/040/050/060/070/080/090","010/020/030/040/050/060/070/080/090"})
	aAdd(aDados, {'P2','08',"400","400","400","400","400"})
	aAdd(aDados, {'P2','10',"100/110/130","100/110/130","100/110/130","100/110/130","100/110/130"})
	aAdd(aDados, {'P2','14',"410/440","410/440","410/440","410/440","410/440"})
	
	aAdd(aDados, {"00","P3",STR0125,STR0125,STR0125,STR0125,STR0125})  //Peru - TABLA 3: ENTIDAD FINANCIERA
	aAdd(aDados, {'P3','00',STR0126,STR0126,STR0126,STR0126,STR0126})                          
	aAdd(aDados, {'P3','02',STR0127,STR0127,STR0127,STR0127,STR0127})                               
	aAdd(aDados, {'P3','03',STR0128,STR0128,STR0128,STR0128,STR0128})                          
	aAdd(aDados, {'P3','05',STR0129,STR0129,STR0129,STR0129,STR0129})                          
	aAdd(aDados, {'P3','07',STR0130,STR0130,STR0130,STR0130,STR0130})                     
	aAdd(aDados, {'P3','08',STR0131,STR0131,STR0131,STR0131,STR0131})                 
	aAdd(aDados, {'P3','09',STR0132,STR0132,STR0132,STR0132,STR0132})                    
	aAdd(aDados, {'P3','11',STR0133,STR0133,STR0133,STR0133,STR0133})                        
	aAdd(aDados, {'P3','12',STR0134,STR0134,STR0134,STR0134,STR0134})                           
	aAdd(aDados, {'P3','16',STR0135,STR0135,STR0135,STR0135,STR0135})                          
	aAdd(aDados, {'P3','18',STR0136,STR0136,STR0136,STR0136,STR0136})                             
	aAdd(aDados, {'P3','22',STR0137,STR0137,STR0137,STR0137,STR0137})   
	aAdd(aDados, {'P3','23',STR0138,STR0138,STR0138,STR0138,STR0138})                        
	aAdd(aDados, {'P3','25',STR0139,STR0139,STR0139,STR0139,STR0139})                          
	aAdd(aDados, {'P3','26',STR0140,STR0140,STR0140,STR0140,STR0140})                           
	aAdd(aDados, {'P3','29',STR0141,STR0141,STR0141,STR0141,STR0141})                          
	aAdd(aDados, {'P3','35',STR0142,STR0142,STR0142,STR0142,STR0142})                
	aAdd(aDados, {'P3','37',STR0143,STR0143,STR0143,STR0143,STR0143})                       
	aAdd(aDados, {'P3','38',STR0144,STR0144,STR0144,STR0144,STR0144})
	aAdd(aDados, {'P3','39',STR0145,STR0145,STR0145,STR0145,STR0145})                              
	aAdd(aDados, {'P3','40',STR0146,STR0146,STR0146,STR0146,STR0146})                        
	aAdd(aDados, {'P3','41',STR0147,STR0147,STR0147,STR0147,STR0147})                       
	aAdd(aDados, {'P3','42',STR0148,STR0148,STR0148,STR0148,STR0148})                     
	aAdd(aDados, {'P3','43',STR0149,STR0149,STR0149,STR0149,STR0149})                        
	aAdd(aDados, {'P3','44',STR0150,STR0150,STR0150,STR0150,STR0150})                           
	aAdd(aDados, {'P3','45',STR0151,STR0151,STR0151,STR0151,STR0151})                           
	aAdd(aDados, {'P3','46',STR0152,STR0152,STR0152,STR0152,STR0152})                     
	aAdd(aDados, {'P3','47',STR0153,STR0153,STR0153,STR0153,STR0153})                              
	aAdd(aDados, {'P3','48',STR0154,STR0154,STR0154,STR0154,STR0154})                           
	aAdd(aDados, {'P3','49',STR0155,STR0155,STR0155,STR0155,STR0155})                           
	aAdd(aDados, {'P3','50',STR0156,STR0156,STR0156,STR0156,STR0156})                          
	aAdd(aDados, {'P3','51',STR0157,STR0157,STR0157,STR0157,STR0157})
	aAdd(aDados, {'P3','52',STR0158,STR0158,STR0158,STR0158,STR0158})
	aAdd(aDados, {'P3','53',STR0159,STR0159,STR0159,STR0159,STR0159})
	aAdd(aDados, {'P3','54',STR0160,STR0160,STR0160,STR0160,STR0160})
	aAdd(aDados, {'P3','55',STR0161,STR0161,STR0161,STR0161,STR0161})
	aAdd(aDados, {'P3','56',STR0162,STR0162,STR0162,STR0162,STR0162})
	aAdd(aDados, {'P3','57',STR0163,STR0163,STR0163,STR0163,STR0163})
	aAdd(aDados, {'P3','58',STR0164,STR0164,STR0164,STR0164,STR0164})
	aAdd(aDados, {'P3','59',STR0165,STR0165,STR0165,STR0165,STR0165})
	aAdd(aDados, {'P3','60',STR0166,STR0166,STR0166,STR0166,STR0166})
	aAdd(aDados, {'P3','61',STR0167,STR0167,STR0167,STR0167,STR0167})
	aAdd(aDados, {'P3','62',STR0168,STR0168,STR0168,STR0168,STR0168})
	aAdd(aDados, {'P3','63',STR0169,STR0169,STR0169,STR0169,STR0169})
	aAdd(aDados, {'P3','64',STR0170,STR0170,STR0170,STR0170,STR0170})
	aAdd(aDados, {'P3','65',STR0171,STR0171,STR0171,STR0171,STR0171})
	aAdd(aDados, {'P3','66',STR0172,STR0172,STR0172,STR0172,STR0172})
	aAdd(aDados, {'P3','67',STR0173,STR0173,STR0173,STR0173,STR0173})
	aAdd(aDados, {'P3','68',STR0174,STR0174,STR0174,STR0174,STR0174})
	aAdd(aDados, {'P3','69',STR0175,STR0175,STR0175,STR0175,STR0175})
	aAdd(aDados, {'P3','70',STR0176,STR0176,STR0176,STR0176,STR0176})
	aAdd(aDados, {'P3','71',STR0177,STR0177,STR0177,STR0177,STR0177})
	aAdd(aDados, {'P3','72',STR0178,STR0178,STR0178,STR0178,STR0178})
	aAdd(aDados, {'P3','73',STR0179,STR0179,STR0179,STR0179,STR0179})
	aAdd(aDados, {'P3','74',STR0180,STR0180,STR0180,STR0180,STR0180})
	aAdd(aDados, {'P3','75',STR0181,STR0181,STR0181,STR0181,STR0181})
	aAdd(aDados, {'P3','76',STR0182,STR0182,STR0182,STR0182,STR0182})
	aAdd(aDados, {'P3','77',STR0183,STR0183,STR0183,STR0183,STR0183})
	aAdd(aDados, {'P3','78',STR0184,STR0184,STR0184,STR0184,STR0184})
	aAdd(aDados, {'P3','79',STR0185,STR0185,STR0185,STR0185,STR0185})
	aAdd(aDados, {'P3','80',STR0186,STR0186,STR0186,STR0186,STR0186})
	aAdd(aDados, {'P3','81',STR0187,STR0187,STR0187,STR0187,STR0187})
	aAdd(aDados, {'P3','82',STR0188,STR0188,STR0188,STR0188,STR0188})
	aAdd(aDados, {'P3','99',STR0189,STR0189,STR0189,STR0189,STR0189})                

	aAdd(aDados, {"00","P4",STR0121,STR0121,STR0121,STR0121,STR0121}) //Peru TABLA 4: TIPO DE MONEDA
	aAdd(aDados, {'P4','1',STR0122,STR0122,STR0122,STR0122,STR0122})
	aAdd(aDados, {'P4','2',STR0123,STR0123,STR0123,STR0123,STR0123})
	aAdd(aDados, {'P4','9',STR0124,STR0124,STR0124,STR0124,STR0124})
                          
	aAdd(aDados, {"00","P5",STR0115,STR0115,STR0115,STR0115,STR0115}) //Peru TABLA 2:TIPO DE DOCUMENTO DE IDENTIDAD
	aAdd(aDados, {'P5','0',STR0116,STR0116,STR0116,STR0116,STR0116})                
	aAdd(aDados, {'P5','1',STR0117,STR0117,STR0117,STR0117,STR0117})                
	aAdd(aDados, {'P5','4',STR0118,STR0118,STR0118,STR0118,STR0118})                
	aAdd(aDados, {'P5','6',STR0119,STR0119,STR0119,STR0119,STR0119})                
	aAdd(aDados, {'P5','7',STR0120,STR0120,STR0120,STR0120,STR0120})                


	//Prenche o array para criar os livros contábeis
	aAdd(aLivros,{'07',STR0006})
	aAdd(aLivros,{'08',STR0007})
	aAdd(aLivros,{'10',STR0009})
	aAdd(aLivros,{'14',STR0013})
	 		
EndIf

aAdd(aDados, {"00","01",STR0112,STR0112,STR0112,STR0112,STR0112})// Módulos do Sistema
aAdd(aDados, {'01','01',STR0032,STR0032,STR0032,STR0032,STR0032})//'Ativo Fixo'
aAdd(aDados, {'01','02',STR0033,STR0033,STR0033,STR0033,STR0033})//'Compras'
aAdd(aDados, {'01','03',STR0034,STR0034,STR0034,STR0034,STR0034})//'Contabilidade'
aAdd(aDados, {'01','04',STR0035,STR0035,STR0035,STR0035,STR0035})//'Estoque'
aAdd(aDados, {'01','05',STR0036,STR0036,STR0036,STR0036,STR0036})//'Faturamento'
aAdd(aDados, {'01','06',STR0037,STR0037,STR0037,STR0037,STR0037})//'Financeiro'
aAdd(aDados, {'01','07',STR0038,STR0038,STR0038,STR0038,STR0038})//'Gest„o de Pessoal'
aAdd(aDados, {'01','08',STR0039,STR0039,STR0039,STR0039,STR0039})//'Faturamento de Servi‡o'
aAdd(aDados, {'01','08',STR0040,STR0040,STR0040,STR0040,STR0040})//'Livros Fiscais'
aAdd(aDados, {'01','10',STR0041,STR0041,STR0041,STR0041,STR0041})//'Planejamento e Controle de Produ‡„o'
aAdd(aDados, {'01','11',STR0042,STR0042,STR0042,STR0042,STR0042})//'Veiculos'
aAdd(aDados, {'01','12',STR0043,STR0043,STR0043,STR0043,STR0043})//'Controle de Lojas'
aAdd(aDados, {'01','13',STR0044,STR0044,STR0044,STR0044,STR0044})//'Telemarketing'
aAdd(aDados, {'01','14',STR0045,STR0045,STR0045,STR0045,STR0045})//'Oficina'
aAdd(aDados, {'01','15',STR0046,STR0046,STR0046,STR0046,STR0046})//'Protheus Report Utility'
aAdd(aDados, {'01','16',STR0047,STR0047,STR0047,STR0047,STR0047})//'Ponto Eletronico'
aAdd(aDados, {'01','17',STR0048,STR0048,STR0048,STR0048,STR0048})//'Controle de Importa‡„o'
aAdd(aDados, {'01','18',STR0049,STR0049,STR0049,STR0049,STR0049})//'Gest„o de Recursos Humanos'
aAdd(aDados, {'01','19',STR0050,STR0050,STR0050,STR0050,STR0050})//'Manuten‡„o Industrial'
aAdd(aDados, {'01','20',STR0051,STR0051,STR0051,STR0051,STR0051})//'Recrutamento e Sele‡„o Pessoal'
aAdd(aDados, {'01','21',STR0052,STR0052,STR0052,STR0052,STR0052})//'Inspeção de Entradas'
aAdd(aDados, {'01','22',STR0053,STR0053,STR0053,STR0053,STR0053})//'Metrologia'
aAdd(aDados, {'01','23',STR0054,STR0054,STR0054,STR0054,STR0054})//'Front Loja'
aAdd(aDados, {'01','24',STR0055,STR0055,STR0055,STR0055,STR0055})//'Controle de Documentos'
aAdd(aDados, {'01','25',STR0056,STR0056,STR0056,STR0056,STR0056})//'Inspecao de Processos'
aAdd(aDados, {'01','26',STR0057,STR0057,STR0057,STR0057,STR0057})//'Treinamento'
aAdd(aDados, {'01','27',STR0058,STR0058,STR0058,STR0058,STR0058})//'Importa‡„o - Financeiro'
aAdd(aDados, {'01','28',STR0059,STR0059,STR0059,STR0059,STR0059})//'Assistˆncia T‚cnica'
aAdd(aDados, {'01','29',STR0060,STR0060,STR0060,STR0060,STR0060})//'Easy Export Control'
aAdd(aDados, {'01','30',STR0061,STR0061,STR0061,STR0061,STR0061})//'Easy Financing'
aAdd(aDados, {'01','31',STR0062,STR0062,STR0062,STR0062,STR0062})//'Easy Accounting'
aAdd(aDados, {'01','32',STR0063,STR0063,STR0063,STR0063,STR0063})//'Administracao de forca de vendas'
aAdd(aDados, {'01','33',STR0064,STR0064,STR0064,STR0064,STR0064})//'Plano de Saude'
aAdd(aDados, {'01','34',STR0065,STR0065,STR0065,STR0065,STR0065})//'Contabilidade Gerencial'
aAdd(aDados, {'01','35',STR0066,STR0066,STR0066,STR0066,STR0066})//'Medicina e Segurança do Trabalho'
aAdd(aDados, {'01','36',STR0067,STR0067,STR0067,STR0067,STR0067})//'Controle de nao conformidade'
aAdd(aDados, {'01','37',STR0068,STR0068,STR0068,STR0068,STR0068})//'Controle de auditoria'
aAdd(aDados, {'01','38',STR0069,STR0069,STR0069,STR0069,STR0069})//'Controle estatistico de processos'
aAdd(aDados, {'01','39',STR0070,STR0070,STR0070,STR0070,STR0070})//'Distribution'
aAdd(aDados, {'01','40',STR0071,STR0071,STR0071,STR0071,STR0071})//'Cargos e Salario'
aAdd(aDados, {'01','41',STR0072,STR0072,STR0072,STR0072,STR0072})//'Auto Pecas'
aAdd(aDados, {'01','42',STR0073,STR0073,STR0073,STR0073,STR0073})//'WMS - Gestao de armazenagem'
aAdd(aDados, {'01','43',STR0074,STR0074,STR0074,STR0074,STR0074})//'TMS - Gestao de Transporte'
aAdd(aDados, {'01','44',STR0075,STR0075,STR0075,STR0075,STR0075})//'TMS - Gestao de Transporte'
aAdd(aDados, {'01','45',STR0076,STR0076,STR0076,STR0076,STR0076})//'TMS - Gestao de Transporte'
aAdd(aDados, {'01','46',STR0077,STR0077,STR0077,STR0077,STR0077})//'Automacao coleta de dados'
aAdd(aDados, {'01','47',STR0078,STR0078,STR0078,STR0078,STR0078})//'PPAP'
aAdd(aDados, {'01','48',STR0079,STR0079,STR0079,STR0079,STR0079})//'REPLICA'
aAdd(aDados, {'01','49',STR0080,STR0080,STR0080,STR0080,STR0080})//'Gestao Educacional'
aAdd(aDados, {'01','50',STR0081,STR0081,STR0081,STR0081,STR0081})//'Easy Drawback Control'
aAdd(aDados, {'01','51',STR0082,STR0082,STR0082,STR0082,STR0082})//'Gestao Hospitalar'
aAdd(aDados, {'01','52',STR0083,STR0083,STR0083,STR0083,STR0083})//'Viewer'
aAdd(aDados, {'01','53',STR0084,STR0084,STR0084,STR0084,STR0084})//'Avaliacao e Pesquisa de desempenho'
aAdd(aDados, {'01','54',STR0085,STR0085,STR0085,STR0085,STR0085})//'Gestao de Prefeituras'
aAdd(aDados, {'01','55',STR0086,STR0086,STR0086,STR0086,STR0086})//'Sistema de Fidelização e Análise de Crédito'
aAdd(aDados, {'01','56',STR0087,STR0087,STR0087,STR0087,STR0087})//'Sistema de Gestão Ambiental'
aAdd(aDados, {'01','57',STR0088,STR0088,STR0088,STR0088,STR0088})//'Planejamento e Controle Orcamentario.'
aAdd(aDados, {'01','58',STR0089,STR0089,STR0089,STR0089,STR0089})//'Gerenciamento de Pesquisa e Resultado'
aAdd(aDados, {'01','59',STR0090,STR0090,STR0090,STR0090,STR0090})//'Gestão de Acervos '
aAdd(aDados, {'01','60',STR0091,STR0091,STR0091,STR0091,STR0091})//'SIGAHEO'
aAdd(aDados, {'01','61',STR0092,STR0092,STR0092,STR0092,STR0092})//'SIGAHGP'
aAdd(aDados, {'01','62',STR0093,STR0093,STR0093,STR0093,STR0093})//'SIGAHHG'
aAdd(aDados, {'01','63',STR0094,STR0094,STR0094,STR0094,STR0094})//'SIGAHPL'
aAdd(aDados, {'01','64',STR0095,STR0095,STR0095,STR0095,STR0095})//'Processos Trabalhistas'
aAdd(aDados, {'01','65',STR0096,STR0096,STR0096,STR0096,STR0096})//'Gestao Advocaticia'
aAdd(aDados, {'01','66',STR0097,STR0097,STR0097,STR0097,STR0097})//'Gestão de Riscos e Sarbanes-Oxley'
aAdd(aDados, {'01','67',STR0098,STR0098,STR0098,STR0098,STR0098})//'Gestao Agricola'
aAdd(aDados, {'01','68',STR0099,STR0099,STR0099,STR0099,STR0099})//'Gestao de Armazens Gerais'
aAdd(aDados, {'01','69',STR0100,STR0100,STR0100,STR0100,STR0100})//'Gestão de Contratos'
aAdd(aDados, {'01','70',STR0101,STR0101,STR0101,STR0101,STR0101})//'Arquitetura Organizacional'
aAdd(aDados, {'01','71',STR0102,STR0102,STR0102,STR0102,STR0102})//'Locação de Veículos'
aAdd(aDados, {'01','72',STR0103,STR0103,STR0103,STR0103,STR0103})//'Photo'
aAdd(aDados, {'01','73',STR0104,STR0104,STR0104,STR0104,STR0104})//'CRM'
aAdd(aDados, {'01','74',STR0105,STR0105,STR0105,STR0105,STR0105})//'BPM'
aAdd(aDados, {'01','75',STR0106,STR0106,STR0106,STR0106,STR0106})//'Apontamento'
aAdd(aDados, {'01','76',STR0107,STR0107,STR0107,STR0107,STR0107})//'Gestão Jurídica'
aAdd(aDados, {'01','77',STR0108,STR0108,STR0108,STR0108,STR0108})//'Pré faturamento de serviço'
aAdd(aDados, {'01','97',STR0109,STR0109,STR0109,STR0109,STR0109})//'Espec¡ficos'
aAdd(aDados, {'01','98',STR0110,STR0110,STR0110,STR0110,STR0110})//'Espec¡ficos I'
aAdd(aDados, {'01','96',STR0111,STR0111,STR0111,STR0111,STR0111})//'Espec¡ficos II '

If cPaisLoc == "COL"
	//Tabelas para idenficação de Terceiros (Conforme a resolução DIAN 004837/2008, artigo 23)
	aAdd(aDados, {"00","C1",STR0190,STR0190,STR0190,STR0190,STR0190})// Tipo de Terceiro  
	aAdd(aDados, {'C1','01',STR0191,STR0191,STR0191,STR0191,STR0191})//'Clientes'
	aAdd(aDados, {'C1','02',STR0192,STR0192,STR0192,STR0192,STR0192})//'Fornecedores'
	aAdd(aDados, {'C1','03',STR0193,STR0193,STR0193,STR0193,STR0193})//'Funcionários'
	aAdd(aDados, {'C1','04',STR0194,STR0194,STR0194,STR0194,STR0194})//'Sócios'
EndIf

//Tabela de apuração de resultado
aAdd(aDados, {"00","LP","APURACAO DE LUCROS E PERDAS","APURACAO DE LUCROS E PERDAS","APURACAO DE LUCROS E PERDAS","APURACAO DE LUCROS E PERDAS","APURACAO DE LUCROS E PERDAS"})// Tipo de Terceiro  
       
For nContFil := 1 to Len(aSM0)
	If aSM0[nContFil][SM0_GRPEMP] != cEmpAnt
		Loop
	EndIf
	
	cFilAnt := aSM0[nContFil][SM0_CODFIL]
	
	// Tratativa para a gestão corporativa
	If cFilProc==NIL .or. Alltrim(cFilProc) != Alltrim(xFilial("CW0")) 
		cFilProc:= xFilial("CW0")
	Else
		Loop
	EndIf

	// Realiza a gravação das tabelas
  	For nX := 1 to Len(aDados)
		If !CW0->( MsSeek( xFilial("CW0") + aDados[nx][1] + aDados[nx][2] ) )
			RecLock("CW0",.T.)
				CW0->CW0_FILIAL :=  xFilial("CW0") 	
				CW0->CW0_TABELA :=  aDados[nx][1] 	
				CW0->CW0_CHAVE  :=  aDados[nx][2] 	
				CW0->CW0_DESC01 :=  aDados[nx][3] 	
				CW0->CW0_DESC02 :=  aDados[nx][4] 	
				CW0->CW0_DESC03 :=  aDados[nx][5] 	
				CW0->CW0_DESC04 :=  aDados[nx][6] 	
				CW0->CW0_DESC05 :=  aDados[nx][7] 	
			MsUnlock()
		EndIf
	Next     

	If lSeqCorr .And. !Empty(aLivros) .And. cSegOfi == '7' 
		CVMIncProc(aLivros)	
	EndIf
Next nContFil   
	
cFilAnt := cFilX
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CVMIncProcºAutor  ³Alvaro Camillo Neto º Data ³  19/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui os livros Diarios por processo                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CVMIncProc(aLivros)
Local aArea 	:= GetArea()
Local aDiarios := {}
Local aCVM		:= {}
Local cSeqIni 	:= STRZERO(1,TamSX3("CVM_SEQULT")[1])
Local cSeqFim	:= ""
Local dDtIni	:= Stod( cValtoChar(Year(dDataBase) ) + "0101" )
Local dDtFim	:= Stod( cValtoChar(Year(dDataBase) ) + "1231" )
Local cSegOfi 	:= "07"
Local cRad 		:= "01"
Local cCalend 	:= ""
Local nX			:= 0

For nX := 1 to Len(aLivros)
	aCVM := { xFilial( "CVM" );
				, aLivros[nX][1] ; 
				, aLivros[nX][2] ;
				, cSegOfi ;
				, dDtIni;
				, dDtFim;
				, StoD( "  /  /  " );
				, cSeqIni;
				, cSeqFim;                                     
				, 1;
				, cRad;
				, cCalend;
				}
	aAdd(aDiarios,aCVM)
Next nX

// Livro Diversos - 99
aCVM := { xFilial( "CVM" );
			, "99" ; 
			, STR0114; // Livro Diário
			, cSegOfi ;
			, dDtIni;
			, dDtFim;
			, StoD( "  /  /  " );
			, cSeqIni;
			, cSeqFim;                                     
			, 1;
			, cRad;
			, cCalend;
			}

aAdd(aDiarios,aCVM)

//Grava os Livros Contábeis
For nX:= 1 to Len(aDiarios)
	CreateCvm( aDiarios[nX] )
Next nX

RestArea(aArea)
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBAtuSXB ³ Autor ³ ----------------------- ³ Data ³ 30/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CTBAtuSXB()

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''

If (cPaisLoc == "BRA")
	//  		XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
EndIf

// Consulta Entidades Contábeis - CV0
aAdd(aSXB,{"CV0","1","01","RE","Entidade Contabil   ","Entidad Contable    ","Account Entities"		,"CV0"})
aAdd(aSXB,{"CV0","2","01","01",""                    ,""                    ,""                    	,"CTB050SXB()"})
aAdd(aSXB,{"CV0","5","01",""  ,""                    ,""                    ,""                    	,"CV0->CV0_CODIGO"})

// Consulta Entidades Contábeis - CV01
aAdd(aSXB,{"CV01","1","01","DB","Entidade Contabil   ","Entidad Contable    ","Account Entities"		,"CV0" 			})
aAdd(aSXB,{"CV01","2","01","02","Codigo"       			,"Codigo"       		,"Code"         		,"" 			})
aAdd(aSXB,{"CV01","4","01","01","Filial              "  ,"Sucursal            " ,"Branch              " ,"CV0_FILIAL" 	})
aAdd(aSXB,{"CV01","4","01","02","Codigo"       			,"Codigo"       		,"Code"         		,"CV0_CODIGO" 	})
aAdd(aSXB,{"CV01","4","01","03","Descricao           "	,"Descripcion         "	,"Description         "	,"CV0_DESC" 	})
aAdd(aSXB,{"CV01","4","01","04","Classe              "	,"Clase               "	,"Class               "	,"CV0_CLASSE" 	})
aAdd(aSXB,{"CV01","5","01",""  ,""             			,""             		,""             		,"CV0->CV0_CODIGO" })
aAdd(aSXB,{"CV01","6","01",""  ,""             			,""             		,""             		,"CV0->CV0_PLANO=cPlano .AND. !EMPTY(CV0->CV0_CODIGO) .AND. CV0->CV0_CODIGO<>cCodigo" })

// Consulta Entidades Contábeis - CV02
aAdd(aSXB,{"CV02","1","01","DB","Entidade Contabil   ","Entidad Contable    ","Account Entities"		,"CV0" 			})
aAdd(aSXB,{"CV02","2","01","01","Plano Contab + Codig"	,"Plan Contab. + Codig"	,"Account.plan + Code "	,"" 			})
aAdd(aSXB,{"CV02","4","01","01","Filial              "  ,"Sucursal            " ,"Branch              " ,"CV0_FILIAL" 	})
aAdd(aSXB,{"CV02","4","01","02","Plano Contab        " 	,"Plan Contab.        "	,"Account.Plan        "	,"CV0_PLANO" 	})
aAdd(aSXB,{"CV02","4","01","03","Descricao           "	,"Descripcion         "	,"Description         "	,"CV0_DESC" 	})
aAdd(aSXB,{"CV02","5","01",""  ,""             			,""             		,""             		,"CV0->CV0_PLANO" })
aAdd(aSXB,{"CV02","6","01",""  ,""             			,""             		,""             		,"EMPTY(CV0->CV0_CODIGO)" })

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf
			
			RecLock("SXB",.T.)
			
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

If dbSeek(Padr("CVC", Len(SXB->XB_ALIAS))+"5"+"01") 
	If Alltrim(SXB->XB_CONTEM) == "CVC_CODPAR"
		RecLock("SXB",.F.)
		SXB->XB_CONTEM := "CVC->CVC_CODPAR"
		MsUnLock()
	EndIf
EndIf

If dbSeek(Padr("CVN2", Len(SXB->XB_ALIAS))+"2"+"0102") 
	RecLock("SXB",.F.)
	dbDelete()
	MsUnLock()
EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBAtuX3F3³ Autor ³ ----------------------- ³ Data ³ 30/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do campo X3_F3            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBAtuX3F3()

Local aSX3	 := {}
Local nX	 := 0

AADD(aSX3,{ "CT0_ENTIDA"	,"CV0"})
AADD(aSX3,{ "CT2_EC05DB"	,"CV0"})
AADD(aSX3,{ "CT2_EC05CR"	,"CV0"})
AADD(aSX3,{ "CT5_EC05DB"	,"CV0"})
AADD(aSX3,{ "CT5_EC05CR"	,"CV0"})
AADD(aSX3,{ "CV0_ENTSUP"	,"CV0"})
AADD(aSX3,{ "CV0_LUCPER"	,"CV0"})
AADD(aSX3,{ "CV0_PONTE"		,"CV0"})
AADD(aSX3,{ "CTT_CCVM"		,"CTT"})
AADD(aSX3,{ "CTT_CCRED"		,"CTT"})
AADD(aSX3,{ "CTD_ITVM"		,"CTD"})
AADD(aSX3,{ "CTD_ITRED"		,"CTD"})
AADD(aSX3,{ "CTH_CLVM"		,"CTH"})
AADD(aSX3,{ "CTH_CLRED"		,"CTH"})








dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If dbSeek(aSX3[nx][1])  .And. Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
		SX3->X3_F3 := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbAjHelp ºAutor  ³Microsiga           º Data ³  29/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta help de criterio de conversaso de moedas             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbAjHelp()
Local aHelpPor, aHelpEng, aHelpEsp

aHelpPor	:= { 	"Especifica o critério de conversão a ser",;
					"utilizado na conversão dos valores      ",;
					"lançados no Lançamento Contábil. Este   ",;
					"critério será utilizado para lançamentos",;
					"a débito na Moeda 03. Os critérios      ",;
					"poderão ser:                            ",;
					"1;9 - Taxa Diária: o sistema efetua a   ",;
					"conversão dos valores pela taxa diária  ",;
					"(informada no Cadastro de Câmbio)       ",;
					"2;8 - Taxa Média: o sistema efetua a    ",;
					"conversão dos valores utilizando a taxa ",;
					"da média do mês (o cálculo da média     ",;
					"mensal é efetuado a partir do Cadastro  ",;
					"de Câmbio).                             ",;
					"3;7 - Taxa Mensal: o sistema efetua a   ",;
					"conversão dos valores utilizando a taxa ",;
					"do último dia do mês (informada no      ",;
					"Cadastro de Câmbio).                    ",;
					"4 - Informada: informado no lançamento -",;
					"o valor da conversão é informada na hora",;
					"do lançamento.                          ",;
					"5 - Não tem conversao: não existe       ",;
					"conversão para essa moeda.              ",;
					"6 - Fixo: terá sempre o mesmo valor     ",;
					"estipulado.                             ",;
					"A - Não Ajusta                          ",;
					"                                        ",;
					"Obs: No caso do critério de conversão a ",;
					"débito ser diferente do crédito, não é  ",;
					"aconselhável que se façam lançamentos   ",;
					"contábeis de partida dobrada. Nesta     ",;
					"situação crie duas linhas de lançamentos",;
					"contábeis (Déb. / Créd.)                ",;
					"Exemplo:                                ",;
					"Conta => 11101                          ",;
					"Crit. Déb. => 1 (Diário)                ",;
					"                                        ",;
					"Conta => 21101                          ",;
					"Crit. Créd. => 2 (Mensal)               ",;
					"                                        ",;
					"No lançamento contábil partida dobrada, ",;
					"o sistema considerará o critério da     ",;
					"última conta digitada. Caso não seja    ",;
					"conveniente esse procedimento, crie duas",;
					"linhas de lançamento contábil.          ",;
}

aHelpEng	:= {	"linhas de lançamento contábil.          ",;
					"Determine the conversion criterion to be",;
					"used while converting the entered values",;
					"in the Accounting Entry. This criterion ",; 
					"will be used for debit entries in       ",;
					"Currency 02. Criteria could be:         ",;
					"1;9- Daily Rate: the system executes the",;
					"value conversion using the daily rate   ",;
					"(informed in the Exchange File)         ",;
					"2;8 - Average Rate: the system executes ",;
					"the value conversion using the monthly  ",;
					"average rate (the monthly average       ",;
					"calculation is executed based on the    ",;
					"Exchange File).                         ",;
					"3;7- Monthly Rate: the system executes  ",;
					"the value conversion using the last day ",;
					"monthly rate (informed in the Exchange  ",;
					"File).                                  ",;
					"4 - Informed: informed in the entry -   ",;
					"the conversion value is informed at the ",;
					" time you register the entry.           ",;
					"5 - There is no conversion: there is    ",;
					"no conversion for this currency.        ",;
					"6 - Fixed: it will always hold the same ",;
					"specific value.                         ",;
					"A - Not Adjust                          ",;
					"                                        ",;
					"Note: In case the debit conversion      ",;
					"criterion is different from the credit  ",;
					"one, accounting double entries are not  ",;
					"advised to be executed. Create two      ",;
					"accounting entry rows (Deb. / Cred.)    ",;
					"Example:                                ",;
					"Account => 11101                        ",;
					"Deb.Crit. => 1 (Daily)                  ",;
					"                                        ",;
					"Account => 21101                        ",;
					"Cred.Crit. => 2 (Monthly)               ",;
					"                                        ",;
					"In the accounting double entry, the     ",;
					"system will consider the last entered   ",;
					"account criterion. If this procedure    ",;
					"is not convenient, create two           ",;
					"accounting entry rows.                  ",;
}


aHelpEsp	:= {	"Especifica el criterio de conversion que ",; 
					"se utilizara en la conversion de los 	  ",;
					"valores registrados en el Asiento        ",;
					"Contable. 								  ",;
					"Este criterio se utilizara para asientos ",;
					"credito en la Moneda 02. los criterios   ",;
					"podran ser:							  ",;
					"1;9 - Tasa Diaria: el sistema efectua la ",;
					"conversion de los valores por la tasa    ",;
					"diaria (informada en el Archivo de       ",;
					"Cambio)                                  ",;
					"2;8 - Tasa Promedio: el sistema efectua  ",;
					"la conversion de los valores utilizando  ",;
					"la tasa del promedio del mes (el calculo ",;
					"del promedio mensual se efectua a partir ",;
					" del Archivo de Cambio).                 ",;
					"3;7- Tasa Mensual: el sistema efectua la ",;
					"conversion de los valores utilizando la  ",;
					"tasa del ultimo dia del mes (informada   ",;
					"en el Archivo de Cambio).                ",;
					"4 - Informada: informado en el asiento - ",;
					"el valor de la conversion se informa en  ",;
					"el momento del asiento.                  ",;
					"5 - No hay conversion: no existe         ",; 
					"conversion para esta moneda.             ",;
					"6 - Fijo: tendra siempre el mismo valor  ",;
					"estipulado.							  ",;
					"A - No Ajust							  ",;
					"                                         ",;
					"Obs.: Si el criterio de conversion a     ",;
					"debito difiere del de credito, no se     ",;
					"recomienda que se hagan asientos         ",;
					"contables de partida doble. En este caso,",;
					"cree dos lineas de asientos contables 	  ",;
					"(Debito/Credito)",;                    
					"Ejemplo:",;
					"Cuenta => 11101 ",;
					"Crit. Deb. => 1 (Diario)",;
					"",;
					"Cuenta => 21101",;
					"Crit. Cred. => 2 (Mensual)",;
					"",;
					"En el asiento contable de partida doble, el sistema",;
					" considerara el criterio de la ultima cuenta ",;
					"digitada. Si este procedimiento no es conveniente, ",;
					"cree dos lineas de asiento contable.",;
}

PutHelp("PCT1_CVD02",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PCT1_CVD03",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PCT1_CVD04",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PCT1_CVD05",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PCT1_CVC02",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PCT1_CVC03",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PCT1_CVC04",aHelpPor,aHelpEng,aHelpEsp,.T.)
PutHelp("PCT1_CVC05",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Digite o código da Visão Gerencial.     " }
aHelpEng	:= { 	"Enter the Management Overview code.     " }
aHelpEsp	:= { 	"Digite el codigo de la Vision de Gestion." }
PutHelp("PCVF_CODIGO",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Digite o código da Entidade Gerencial.  " }
aHelpEng	:= { 	"Type the Managerial Entity code.        " }
aHelpEsp	:= { 	"Informe el codigo de la Entidad Adminis-",;
					"trativa.                                " }
PutHelp("PCVF_CONTAG",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Digite a ordem de exibição desta Visão  ",;
					"Gerencial.                              " }
aHelpEng	:= { 	"Enter the sequence in which this        ",;
					"Management Overview will be displayed.  " }
aHelpEsp	:= { 	"Digite la orden de exhibicion de esta   ",;
					"vision de gestion.                      " }
PutHelp("PCVF_ORDEM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Define se a classe da Entidade Gerencial",;
					"é analítica ou sintética.               " }
aHelpEng	:= { 	"Define whether the Managerial Entity    ",;
					"class is detailed or summarized.        " }
aHelpEsp	:= { 	"Define si el tipo de entidad administra-",;
					"tiva es analitica o sintetica.          " }
PutHelp("PCVF_CLASSE",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Digite o código da entidade gerencial   ",;
					"superior.                               " }
aHelpEng	:= { 	"Type the superior manag. entity code.	 " }
aHelpEsp	:= { 	"Informe el codigo de la entidad adminis-",;
					"trativa superior.                       " }
PutHelp("PCVF_CTASUP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Digite a descrição da Entidade Gerencial" }
aHelpEng	:= { 	"Type the Manag. Entity description.     " }
aHelpEsp	:= { 	"Informe la descripcion de la Entidad    ",;
					"Administrativa.                         " }
PutHelp("PCVF_DESCCG",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Define a condição normal da entidade.   ",;
					"1=Debito                                ",;
					"2=Credito                               " }
aHelpEng	:= { 	"Define entity normal condition.         ",;
					"1=Debt;2=Credit                         " }
aHelpEsp	:= { 	"Define la condicion normal de la entidad",;
					"1= Debito; 2= Credito.                  " }
PutHelp("PCVF_NORMAL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor	:= { 	"Indica em que coluna será impressa a    ",;
					"informação. Utilizado em relatorios de  ",;
					"Visão Gerencial: Balanco Patrimonial e  ",;
					"Mutações do Patrimonio Liquido. Caso    ",;
					"seja outro relatório, deixe o campo com ",;
					"'Nenhuma'.                              " }
aHelpEng	:= { 	"It shows the column in which the        ",;
					"information will be printed. It is used ",;
					"in Management Overview reports: Balance ",;
					"Sheet and Net Equity Mutations. If it is",;
					"a different report, leave the field     ",;
					"empty.                                  " }
aHelpEsp	:= { 	"Indica en cual columna se imprimira la  ",;
					"informacion. Utilizado en informes de   ",;
					"Vision de Gestion: Balance Patrimonial y",;
					"Mutaciones del Patrimonio Neto. Si se   ",;
					"trata de otro informe, deje el campo    ",;
					"con 'Ninguna'.                          " }
PutHelp("PCVF_COLUNA",aHelpPor,aHelpEng,aHelpEsp,.T.)
			         
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBAtuSX1 ³ Autor ³ TOTVS					³ Data ³ 06/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SX1				  				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBAtuSX1() 
Local aGrupo	:={}
Local i			:=0     
Local nTamFilial:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )

//Ajusta Consulta padrao de Filiais//
DbSelectArea("SX1")
DbSetOrder(1)
aaDD(aGrupo,{"CTB210","29"})
aaDD(aGrupo,{"CTB210","30"})
aaDD(aGrupo,{"CTB211","30"})
aaDD(aGrupo,{"CTB211","31"})
aaDD(aGrupo,{"CTB215","07"})
aaDD(aGrupo,{"CTB215","08"})
aaDD(aGrupo,{"CTB280","12"})
aaDD(aGrupo,{"CTB280","13"})
aaDD(aGrupo,{"CTBNFE","06"})
aaDD(aGrupo,{"CTBNFE","07"})
aaDD(aGrupo,{"CTBNFE","07"})
aaDD(aGrupo,{"CTBNFE","08"})    

For i=1 to Len(aGrupo)
	If SX1->(dbSeek(Padr(aGrupo[i][1],Len(SX1->X1_GRUPO))+aGrupo[i][2])) 
		If X1_F3<>"SM0_01"
			RecLock("SX1",.F.)
			X1_F3:="SM0_01"
		EndIf		
		If X1_TAMANHO <> nTamFilial
			RecLock("SX1",.F.)
			X1_TAMANHO := nTamFilial
		EndIf
	EndIf
Next i

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CTBAtuSX5ºAutor  ³ José Lucas         º Data ³  20/07/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que realiza a carga da tabela SX5 para a tabela TB. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBAtuSX5()
Local aDados 	:= {}
Local aArea		:= GetArea()
Local nX		:= 0

SX5->(dbSelectArea("SX5"))
SX5->(dbSetOrder(1)) 		// SX5->X5_FILIAL + SX5->X5_TABELA + SX5->X5_CHAVE

If cPaisLoc == "COL"
	//Tabela para idenficação do Tipo de Documento de Terceiros (Conforme a resolução DIAN 004837/2008, artigo 23)
	AADD(aDados,{"00","TB","TIPOS DE DOCUMENTO"  		    ,"TIPOS DE DOCUMENTO" 		  		,"DOCUMENT TYPES"  })
	AADD(aDados,{"TB","11","Registro Civil de Nascimento"  	,"Registro Civil de Nascimiento"	,"Record Born Date"    })
	AADD(aDados,{"TB","12","Cartão de Identidade"		    ,"Cedula de Identidad"	      		,"Id. Card"  })
	AADD(aDados,{"TB","13","Cédula de Cidadania"		    ,"Cedula de Ciudadania"	      		,"Citizen Card"    })
	AADD(aDados,{"TB","21","Cartão Id. de Estrageiros"     	,"Tarjeta de Extranjeria" 	  		,"Foreigen Id. Card"   })
	AADD(aDados,{"TB","22","Cédula para Id. de Estrangeios"	,"Cedula de Extranjeria"	  		,"Foreigen Id. Document"   })
	AADD(aDados,{"TB","31","N.I.T."						    ,"N.I.T." 					  		,"N.I.T."   })
	AADD(aDados,{"TB","41","Passaporte"						,"Pasaporte"			 	 		,"Passport"   })
	AADD(aDados,{"TB","42","Documento Estrangeiro"		    ,"Documento Extranjero" 	  		,"Foreigen Document"   })
	AADD(aDados,{"TB","43","Sem identificação do Exterior" 	,"Sin identificación del Exterior"	,"No Foreigen Id. Document"   })
EndIf
If cPaisLoc == "PER"
	//Tabela para idenficação do Tipo de Documento de Terceiros , incluir somente o "06" e "00" .
	AADD(aDados,{"00","TB","TIPOS DE DOCUMENTO","TIPOS DE DOCUMENTO","DOCUMENT TYPES" })
	AADD(aDados,{"TB","06","Registro Unico de Contribuinte","Registro Unico de Contribuyente" ,"R.U.C" })
	AADD(aDados,{"TB","00","Outros Tipos de Documentos","Otros Tipos de Documentos","Others Documents Type" })
EndIf

// Realiza a gravação na tabela SX5.
For nX := 1 to Len(aDados)
	If ! SX5->( MsSeek( xFilial("SX5") + aDados[nx][1] + aDados[nx][2] ) )
		RecLock("SX5",.T.)
			SX5->X5_FILIAL  :=  xFilial("SX5")         	
			SX5->X5_TABELA  :=  aDados[nX][1] 	
			SX5->X5_CHAVE   :=  aDados[nX][2] 	
			SX5->X5_DESCRI  :=  aDados[nX][3] 	
			SX5->X5_DESCSPA :=  aDados[nX][4] 	
			SX5->X5_DESCENG :=  aDados[nX][5] 	
		MsUnlock()
	EndIf
Next
RestArea(aArea)
Return
