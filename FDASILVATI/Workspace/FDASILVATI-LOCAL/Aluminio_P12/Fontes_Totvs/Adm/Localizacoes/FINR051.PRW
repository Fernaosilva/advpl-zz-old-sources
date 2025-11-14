#INCLUDE "FINR051.ch"
#include "protheus.ch"
#include "report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR051   ºAutor  ³Bruno Sobieski      º Data ³  08/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio de comprovantes de detracciones PERU              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FINR051()
Local oReport
Local oSA2
Local oSE2
Private cAlias := GetNextAlias()

AjustaSX1()
Pergunte("FINR051",.F.)

DEFINE REPORT oReport NAME "FINR051" TITLE STR0001 PARAMETER "FINR051" ACTION {|oReport| PrintReport(cAlias,oReport)} //"Detrações"

	DEFINE SECTION oSA2 OF oReport TITLE STR0002 TABLES "SA2","SE2" ORDERS {STR0003,STR0004,STR0005,STR0006} //"Títulos de detração"###'Emissão'###'Baixa'###'Data depósito'###'Nro comprovante'

		DEFINE CELL NAME "A2_COD" OF oSA2 ALIAS "SA2"
		DEFINE CELL NAME "A2_LOJA" OF oSA2 ALIAS "SA2"
		DEFINE CELL NAME "A2_NOME" OF oSA2 ALIAS "SA2"

		DEFINE CELL NAME "E2_NUM" OF oSA2 ALIAS "SE2"
		DEFINE CELL NAME "E2_PREFIXO" OF oSA2 ALIAS "SE2"
		DEFINE CELL NAME "E2_TIPO"  OF oSA2 ALIAS "SE2"
		DEFINE CELL NAME "E2_EMIS1" OF oSA2 ALIAS "SE2"
		DEFINE CELL NAME "E2_BAIXA" OF oSA2 ALIAS "SE2"
		DEFINE CELL NAME "E2_VALOR" OF oSA2 BLOCK {|| (cAlias)->E2_VALOR * Iif((cAlias)->E2_TIPO=="TXA",-1,1) } ALIAS "SE2"

		DEFINE CELL NAME "FE_EMISSAO" OF oSA2 TITLE STR0007 ALIAS "SFE" //"Dt. Deposito"
		DEFINE CELL NAME "FE_CERTDET" OF oSA2 ALIAS "SFE"

		DEFINE FUNCTION FROM oSA2:Cell("E2_VALOR") FUNCTION SUM
		
		oBreak	:=	TRBreak():New ( oSA2, {|| E2_FORNECE } , STR0008 , .f. /*[ lTotalInLine ]*/)  //'Total fornecedor'
		TRFunction():New(oSA2:Cell("E2_VALOR"),"","SUM",oBreak,,,,.F.,.F.)

		

oReport:PrintDialog()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor   ³Bruno Sobieski      º Data ³  08/18/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Endereçamento para funcao de impressao                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(cAlias,oReport)

#IFDEF TOP
	Local cChave		
	Local nOrder := oReport:Section(1):GetOrder()  
	If mv_par11 > 2
  		oReport:Section(1):Cell("FE_CERTDET"):Hide()
  		oReport:Section(1):Cell("FE_CERTDET"):SetTitle('')
  		oReport:Section(1):Cell("FE_CERTDET"):SetSize(0)	
  		oReport:Section(1):Cell("FE_EMISSAO"):Hide()
  		oReport:Section(1):Cell("FE_EMISSAO"):SetTitle('')
  		oReport:Section(1):Cell("FE_EMISSAO"):SetSize(0)	
	Endif
	If nOrder == 1
		cChave	:="%A2_COD,A2_LOJA,E2_EMIS1,E2_TIPO,E2_PREFIXO,E2_NUM%"  
	ElseIf nOrder == 2
		cChave	:="%A2_COD,A2_LOJA,E2_BAIXA,E2_TIPO,E2_PREFIXO,E2_NUM%"
	ElseIf	nOrder == 3
		cChave	:="%A2_COD,A2_LOJA,FE_EMISSAO,FE_CERTDET%"
	ElseIf	nOrder == 4
		cChave	:="%A2_COD,A2_LOJA,FE_CERTDET,FE_EMISSAO%"
	Endif	
	MakeSqlExp("FINR051")
BEGIN REPORT QUERY oReport:Section(1)
If mv_par11 == 1
	
	BeginSql alias cAlias
		SELECT A2_COD,A2_LOJA,A2_NOME, E2_FORNECE,E2_LOJA,E2_EMIS1,E2_PREFIXO, E2_TIPO, E2_NUM, E2_VALOR , E2_BAIXA, FE_CERTDET , FE_EMISSAO
		FROM %table:SA2% SA2, %table:SE2% SE2
		LEFT JOIN %table:SFE% SFE ON  (
			FE_FILIAL =  %xfilial:SFE% AND 
			FE_FORNECE = E2_FORNECE AND
			FE_LOJA = E2_LOJA AND
			FE_NFISCAL = E2_NUM AND
			FE_SERIE = E2_PREFIXO AND
			FE_ESPECIE = E2_TIPO AND
			FE_PARCELA = E2_PARCELA AND
			FE_TIPO = 'D' AND
			SFE.%notDel% )

		WHERE A2_FILIAL = %xfilial:SA2% AND SA2.%notDel% AND
			E2_FILIAL = %xfilial:SE2% AND SE2.%notDel% AND 
			E2_NATUREZ = %EXP:mv_par12% AND
			E2_FORNECE = A2_COD AND
			E2_LOJA = A2_LOJA AND
			A2_COD >= %exp:mv_par01% AND
			A2_LOJA>= %exp:mv_par02% AND
			A2_COD <= %exp:mv_par03% AND
			A2_LOJA<= %exp:mv_par04% AND
			E2_EMIS1 BETWEEN %exp:mv_par05 % AND %exp:mv_par06 %  AND
			E2_TIPO  IN ('TX ','TXA') 
		
		ORDER BY %Exp:cChave%
	EndSql
ElseIf mv_par11 == 2	
	BeginSql alias cAlias
		SELECT A2_COD,A2_LOJA,A2_NOME, E2_FORNECE,E2_LOJA,E2_PREFIXO, E2_EMIS1,E2_TIPO, E2_NUM, E2_VALOR , E2_BAIXA, FE_CERTDET , FE_EMISSAO
		FROM %table:SA2% SA2, %table:SE2% SE2,%table:SFE% SFE 
		WHERE A2_FILIAL = %xfilial:SA2% AND SA2.%notDel% AND
			E2_FILIAL = %xfilial:SE2% AND SE2.%notDel% AND 
			E2_FORNECE = A2_COD AND
			E2_NATUREZ = %EXP:mv_par12% AND
			E2_LOJA = A2_LOJA AND
			A2_COD >= %exp:mv_par01% AND
			A2_LOJA>= %exp:mv_par02% AND
			A2_COD <= %exp:mv_par03% AND
			A2_LOJA<= %exp:mv_par04% AND
			E2_EMIS1 BETWEEN %exp:mv_par05 % AND %exp:mv_par06 %  AND
			E2_TIPO  IN ('TX ','TXA') AND						
			FE_FILIAL =  %xfilial:SFE% AND 
			FE_FORNECE = E2_FORNECE AND
			FE_LOJA = E2_LOJA AND
			FE_NFISCAL = E2_NUM AND
			FE_SERIE = E2_PREFIXO AND
			FE_TIPO = 'D' AND
			FE_ESPECIE = E2_TIPO AND
			FE_PARCELA = E2_PARCELA AND
			
			FE_EMISSAO 	BETWEEN %exp:mv_par07% AND %exp:mv_par08% AND
			FE_CERTDET BETWEEN %exp:mv_par09% AND %exp:mv_par10% AND
			SFE.%notDel% 
		
		ORDER BY %Exp:cChave%
	EndSql
ElseIf mv_par11 == 3                                                                                                                           
	//Os D_E_L_E_T_ para FE_CERTDET e para fe_emissao sao pois o embedded nao suporta o comando "'' as campo"
	BeginSql alias cAlias
		SELECT A2_COD,A2_LOJA,A2_NOME, E2_FORNECE,E2_LOJA,E2_PREFIXO, E2_EMIS1,E2_TIPO, E2_NUM, E2_VALOR , E2_BAIXA, SA2.D_E_L_E_T_  FE_CERTDET , SA2.D_E_L_E_T_  FE_EMISSAO
		FROM %table:SA2% SA2, %table:SE2% SE2
		WHERE A2_FILIAL = %xfilial:SA2% AND SA2.%notDel% AND
			E2_FILIAL = %xfilial:SE2% AND SE2.%notDel% AND 
			E2_FORNECE = A2_COD AND
			E2_LOJA = A2_LOJA AND
			E2_NATUREZ = %EXP:mv_par12% AND
			A2_COD >= %exp:mv_par01% AND
			A2_LOJA>= %exp:mv_par02% AND
			A2_COD <= %exp:mv_par03% AND
			A2_LOJA<= %exp:mv_par04% AND
			E2_EMIS1 BETWEEN %exp:mv_par05 % AND %exp:mv_par06 %  AND
			E2_TIPO  IN ('TX ','TXA') AND						
			E2_BAIXA = ' '
		
		ORDER BY %Exp:cChave%
	EndSql
ElseIf mv_par11 == 4	
	BeginSql alias cAlias
		SELECT A2_COD,A2_LOJA,A2_NOME, E2_FORNECE,E2_LOJA,E2_PREFIXO, E2_EMIS1,E2_TIPO, E2_NUM, E2_VALOR , E2_BAIXA, SA2.D_E_L_E_T_  FE_CERTDET , SA2.D_E_L_E_T_  FE_EMISSAO
		FROM %table:SA2% SA2, %table:SE2% SE2
		WHERE A2_FILIAL = %xfilial:SA2% AND SA2.%notDel% AND
			E2_FILIAL = %xfilial:SE2% AND SE2.%notDel% AND 
			E2_FORNECE = A2_COD AND
			E2_NATUREZ = %EXP:mv_par12% AND
			E2_LOJA = A2_LOJA AND
			A2_COD >= %exp:mv_par01% AND
			A2_LOJA>= %exp:mv_par02% AND
			A2_COD <= %exp:mv_par03% AND
			A2_LOJA<= %exp:mv_par04% AND
			E2_EMIS1 BETWEEN %exp:mv_par05 % AND %exp:mv_par06 %  AND
			E2_TIPO  IN ('TX ','TXA') AND						
			E2_BAIXA <> ' '  AND    
				(SELECT COUNT(*) FROM  %table:SFE% SFE
					WHERE FE_FILIAL =  %xfilial:SFE% AND      
					FE_FORNECE = E2_FORNECE AND
					FE_LOJA = E2_LOJA AND
					FE_PARCELA = E2_PARCELA AND
					FE_NFISCAL = E2_NUM AND
					FE_SERIE = E2_PREFIXO AND
					FE_TIPO = 'D' AND
					FE_ESPECIE = E2_TIPO AND
					SFE.%notDel%) = 0
					
		ORDER BY %Exp:cChave%
	EndSql
Endif
END REPORT QUERY oReport:Section(1) 
	
oReport:Section(1):Print()
#ENDIF
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Bruno Sobieski      º Data ³18.08.2010   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta perguntas da tabela SX1                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR051                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea := GetArea()
//Local aHelpPor	:= {}
//Local aHelpEng	:= {}
//Local aHelpSpa	:= {}
Local aRegs		:= {}  
Local nTamTit1,nTamtit2       
Local cGrupoSX31,cGrupoSX32
Local cNaturez	:=	CriaVar("E2_NATUREZ")

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("A2_COD")     
nTamTit1	:= SX3->X3_TAMANHO
cGrupoSX31	:= SX3->X3_GRPSXG  
dbSeek("A2_LOJA")     
nTamTit2	:= SX3->X3_TAMANHO
cGrupoSX32	:= SX3->X3_GRPSXG  
dbSetOrder(1)
SFB->(DbSetOrder(1))
SED->(DbSetOrder(1))
If SFB->(DbSeek(xFilial()+"DIG")) .and. SED->(DBSeek(xFilial()+SFB->FB_NATUREZ))
	cNaturez:=	SFB->FB_NATUREZ
Endif

//            cPerg	Ordem	PergPort          cPerSpa        cPerEng                 cVar  Tipo     nTam   1 2 3    4   cVar01  cDef01  	 cDefSpa1    cDefEng1    cCont01	        cVar02	   cDef02           cDefSpa2         cDefEng2   cCnt02 cVar03 cDef03   cDefSpa3  cDefEng3  	cCnt03	cVar04	cDef04  cDefSpa4  cDefEng4  cCnt04 	cVar05 	 cDef05	 cDefSpa5  cDefEng5	 cCnt05	 cF3	cGrpSxg  cPyme	 aHelpPor aHelpEng	aHelpSpa  cHelp
AAdd(aRegs,{"FINR051", "01","Fornecedor de ?"  ,"¿De Proveedor?"  ,"From Supplier  ?",  "mv_ch1","C",nTamTit1,0,0,"G","","mv_par01",""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "FOR",   cGrupoSX31, "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "02","Loja de       ?"  ,"¿De sucursal ?"  ,"From Branch    ?",  "mv_ch2","C",nTamTit2,0,0,"G","","mv_par02",""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   ""   ,   cGrupoSX32, "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "03","Fornecedor ate ?" ,"¿A Proveedor ?"  ,"To Supplier    ?",  "mv_ch3","C",nTamTit1,0,0,"G","","mv_par03",""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",  ""   ,   "FOR",   cGrupoSX31, "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "04","Loja ate      ?"  ,"¿A sucursal  ?"  ,"To Branch      ?",  "mv_ch4","C",nTamTit2,0,0,"G","","mv_par04",""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "",   cGrupoSX32, "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "05","Data detr. de?"   ,"¿De fecha detr. ?","From detr. date?",  "mv_ch5","D",8      ,0,0,"G","","mv_par05",""		,	   "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",  ""   ,   "" ,             , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "06","Data detr. a ?"   ,"¿A fecha detr.?" ,"To detr. date  ?",  "mv_ch6","D",8       ,0,0,"G","","mv_par06",""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "",             , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "07","Data compr. de?"  ,"¿De fecha const.?","From detr.doc.date?",  "mv_ch7","D",8   ,0,0,"G","","mv_par07",""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",  ""   ,   "" ,             , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "08","Data compr. a ?"  ,"¿A fecha const.?" ,"To detr.doc.date  ?",  "mv_ch8","D",8   ,0,0,"G","","mv_par08",""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "",             , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "09","Comprovante de?"  ,"¿De constancia?","From deposit doc.?",  "mv_ch9","C",20,0,0,"G","","mv_par09"     ,""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",  ""   ,   "" ,             , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "10","Comprovante a ?"  ,"¿A constancia ?" ,"To deposit doc  ?",  "mv_cha","C",20,0,0,"G","","mv_par10"     ,""		,      "",         "",         "",               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "",             , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "11","Imprimir      ?"  ,"¿Imprimir     ?" ,"Print           ?",  "mv_chb","N",1,0,1,"C" ,"","mv_par11"     ,"Todo"  ,  "Todo",      "All",         "",               "","Depositados","Depositados",	"Deposited",       "",    "", "Em aberto","En abierto","Not payed",     "","","Nao depositados","No depositados","Not deposited",      "",     "",      "",     "",       "",      "",   "",             , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FINR051", "12","Natureza Det. ?"  ,"¿Modalidad Det.?","Det. Class      ?",  "mv_chc","C",TamSX3("ED_CODIGO")[1],0,0,"G","","mv_par12","",      "",         "",         cNaturez,               "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "SED",   "", "S",     "",      "",        "",     ""})

ValidPerg(aRegs,"FINR051",.T.)

aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}

AADD(aHelpPor,'Código de fornecedor inicial do intervalo')
AADD(aHelpSpa,'Código de proveedor inicial del intervalo')
AADD(aHelpEng,'Supplier initial code')
PutSX1Help("P.FINR05101.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Código de loja inicial do intervalo')
AADD(aHelpSpa,'Código de sucursal inicial del intervalo')
AADD(aHelpEng,'Branch initial code')
PutSX1Help("P.FINR05102.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Código de Fornecedor final do intervalo')
AADD(aHelpSpa,'Código de proveedor final del intervalo')
AADD(aHelpEng,'Supplier final code')
PutSX1Help("P.FINR05103.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Código de loja final do intervalo')
AADD(aHelpSpa,'Código de sucursal final del intervalo')
AADD(aHelpEng,'Branch final code')
PutSX1Help("P.FINR05104.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Data inicial do titulo')
AADD(aHelpSpa,'Fecha inicial del titulo')
AADD(aHelpEng,'Bill initial date')
PutSX1Help("P.FINR05105.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Data final do titulo')
AADD(aHelpSpa,'Fecha final del titulo')
AADD(aHelpEng,'Bill final date')
PutSX1Help("P.FINR05106.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Data inicial de depósito.')
AADD(aHelpPor,'Parâmetro válido unicamente ')
AADD(aHelpPor,'quando selecionada a opção')
AADD(aHelpPor,'imprimir = Depositados.')
AADD(aHelpSpa,'Fecha inicial de deposito')
AADD(aHelpSpa,'Parametro válido unicamente ')
AADD(aHelpSpa,'cuando seleccionada la opción')
AADD(aHelpSpa,'IMPRIMIR = DEPOSITADOS.')
AADD(aHelpEng,'Deposit initial date.')
AADD(aHelpEng,'Parameter valid only if selected')
AADD(aHelpEng,'the PRINT = DEPOSITED parameter')

PutSX1Help("P.FINR05107.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Data final de depósito.')
AADD(aHelpPor,'Parâmetro válido unicamente ')
AADD(aHelpPor,'quando selecionada a opção')
AADD(aHelpPor,'imprimir = Depositados.')
AADD(aHelpSpa,'Fecha final de depósito.')
AADD(aHelpSpa,'Parametro válido unicamente ')
AADD(aHelpSpa,'cuando seleccionada la opción')
AADD(aHelpSpa,'IMPRIMIR = DEPOSITADOS.')
AADD(aHelpEng,'Deposit final date.')        
AADD(aHelpEng,'Parameter valid only if selected')
AADD(aHelpEng,'the PRINT = DEPOSITED parameter')

PutSX1Help("P.FINR05108.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Comprovante inicial.')
AADD(aHelpPor,'Parâmetro válido unicamente ')
AADD(aHelpPor,'quando selecionada a opção')
AADD(aHelpPor,'imprimir = Depositados.')
AADD(aHelpSpa,'Constancia inicial.')
AADD(aHelpSpa,'Parametro válido unicamente ')
AADD(aHelpSpa,'cuando seleccionada la opción')
AADD(aHelpSpa,'IMPRIMIR = DEPOSITADOS.')
AADD(aHelpEng,'Initial detracción document.')
AADD(aHelpEng,'Parameter valid only if selected')
AADD(aHelpEng,'the PRINT = DEPOSITED parameter')
PutSX1Help("P.FINR05109.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Comprovante final.' )
AADD(aHelpPor,'Parâmetro válido unicamente ')
AADD(aHelpPor,'quando selecionada a opção')
AADD(aHelpPor,'imprimir = Depositados.')
AADD(aHelpSpa,'Constancia final. ')
AADD(aHelpSpa,'Parametro válido unicamente ')
AADD(aHelpSpa,'cuando seleccionada la opción')
AADD(aHelpSpa,'IMPRIMIR = DEPOSITADOS.')
AADD(aHelpEng,'Final detraccion document')
AADD(aHelpEng,'Parameter valid only if selected')
AADD(aHelpEng,'the PRINT = DEPOSITED parameter')
PutSX1Help("P.FINR05110.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Selecione a opção de filtro para os')
AADD(aHelpPor,'titulos de detraccion, segundo a ')
AADD(aHelpPor,'situacao do título.')
AADD(aHelpSpa,'Seleccione la opción de filtro para')
AADD(aHelpSpa,'los titulos de detraccion, segun la ')
AADD(aHelpSpa,'situacion del título.')
AADD(aHelpEng,'Select the filter option considering')
AADD(aHelpEng,'the bill situation')
PutSX1Help("P.FINR05111.",aHelpPor,aHelpEng,aHelpSpa)
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {}
AADD(aHelpPor,'Indique a natureza que identifica')
AADD(aHelpPor,'os titulos de detraccion')
AADD(aHelpSpa,'Indique la modalidad que identifica')
AADD(aHelpSpa,'los titulos de detraccion')
AADD(aHelpEng,'Select de class that identifies')
AADD(aHelpEng,'the detraccion bills')
PutSX1Help("P.FINR05112.",aHelpPor,aHelpEng,aHelpSpa)

                                                                                                                                                                                                                                                 
RestArea( aArea )
Return