#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FISA015.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FISA015  ³ Autor ³ Hermes Ferreira       ³ Data ³16/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Permitir que seja gerado um certificado de retenção dos    ³±±
±±³          ³ impostos IVA,ICA ou na Fonte								    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FISA015                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gera Certificado de Retenção                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÃÄÄÄÄÄÄÄÄÃÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Laura Medina³15/03/13³TFVWHC³ Se agrego el campo F1_VALIMP1 para impre-³±±
±±³            ³        ³      ³ sion en el Certificado de Ret. IVA       ³±±
±±³Alf. Medrano³19/05/16³TUMAXX³se agregan las Func. FISA15F2() que obtie ³±±
±±³            ³        ³      ³ne Nota Credito, FIS015GR() agrupa, suma  ³±±
±±³            ³        ³      ³y resta las Fact / notas credito FIS015VS ³±±
±±³            ³        ³      ³obtiene Relacion Cod Fiscales COLOMBIA    ³±±
±±³Alf. Medrano³02/06/16³TUMAXX³se quita dbclosearea en fun FIS015VS      ³±±
±±³            ³        ³      ³ajuste de query en fun FISA15F2           ³±±
±±³Alf. Medrano³15/06/16³TUMAXX³En la función FISA15F2() se asigna filtro ³±±
±±³            ³        ³      ³para que solo obtenga notas de Crédito del³±±
±±³            ³        ³      ³proveedor NCP. En la func FIS015GR() se   ³±±
±±³            ³        ³      ³agrega condición para Validar NCP         ³±±
±±³            ³        ³      ³En la func FISA015() se asigna el filtro  ³±±
±±³            ³        ³      ³de Especie para excluir de la consulta las³±±
±±³            ³        ³      ³Notas de Credito. En la func FGrvCrt() se ³±±
±±³            ³        ³      ³asigna la Especie al Array alCertRet      ³±±
±±³            ³        ³      ³COLOMBIA                                  ³±±
±±³Alf. Medrano³22/06/16³TUMAXX³Se actualiza consulta en Func. FISA015    ³±±
±±³            ³        ³      ³mostraran solo las Fact y notas Créd/Deb  ³±±
±±³            ³        ³      ³con especie NF, NDP y NCI.                ³±±
±±³            ³        ³      ³En la func FISA15F2() se actualiza consul-³±±
±±³            ³        ³      ³ta para mostrar solo las  notas Créd/Deb  ³±±
±±³            ³        ³      ³con especie NCP y NDI. En Func. FIS015GR()³±±
±±³            ³        ³      ³se agrega condición para Validar NDI. COL ³±±
±±³Alf. Medrano³22/06/16³TVPSL8³Actualización de fun FISA015 para obtener ³±±
±±³            ³        ³      ³valores de impuesto y de base de  SF3 para³±±
±±³            ³        ³      ³mostrar conversión de Dlls a moneda local.³±±
±±³            ³        ³      ³En la fun FIS015GR se agrega la resta del ³±±
±±³            ³        ³      ³Valor retención de las notas NCP y NCI    ³±±
±±³            ³        ³      ³tambien se modifica para mostrar una vez  ³±±
±±³            ³        ³      ³notificación de exclusión y que solo se   ³±±
±±³            ³        ³      ³borre lo que le corresponde en Tipo       ³±±
±±³            ³        ³      ³(IVA, ICA, FUENTE) COLOMBIA               ³±±
±±³Alf. Medrano³23/08/16³TVUOWT³Para la Reimpresión se toma el COF del    ³±±
±±³            ³        ³      ³campo FE_COF y la Especie de FE_ESPECIE,  ³±±
±±³            ³        ³      ³a estos campos se les asigna valores en   ³±±
±±³            ³        ³      ³func. FGrvCrt()y en la Func FQrIEc() se   ³±±
±±³            ³        ³      ³seleccionan en el query. En la Func.      ³±±
±±³            ³        ³      ³FIS015GR() para el informe IVA e ICA se   ³±±
±±³            ³        ³      ³realiza agrupación por Especie se toma tam³±±
±±³            ³        ³      ³del campo FE_ESPECIE. En la Func FIS015VS ³±±
±±³            ³        ³      ³para la condición de COF se utiliza el    ³±±
±±³            ³        ³      ³tamaño del campo FE_COF. COLOMBIA         ³±±
±±³Alf. Medrano³26/09/16³      ³En la func FIS015GR se quita Filtro Fecha ³±±
±±³            ³        ³      ³en el ordenamiento del Array alDados y en ³±±
±±³            ³        ³      ³ciclo While para IVA, ICA y Fuente        ³±±
±±³            ³        ³      ³En la func FQrIEc se marcan los registros ³±±
±±³            ³        ³      ³NF, NDP y NCI con 1 y NDI y NCP con 2 Para³±±
±±³            ³        ³      ³diferenciar si sumaran o restaran         ³±±
±±³Alf. Medrano³04/10/16³      ³Se suma y resta el Iva de Operación. IVA  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FISA015()

Local lAviso1	:= .T.
Local lAviso2	:= .T.
Local lExc		:= .F.
Local clPerg	:= Iif(cPaisLoc$"EQU|VEN","FISA015E","FISA015")
Local clQryTl	:= ""
Local cTmp		:= ""
Local clDescImp	:= ""
Local cPref 	:= ""
Local cArqTMP1	:= ""
Local cNumDoc	:= ""                                               
Local cSerie	:= ""
Local cCliFor	:= ""
Local cLoja		:= ""
Local cEspecie	:= ""
Local cConcept	:= ""
Local cChave    := ""
Local cIndice   := ""
Local cTes    	:= ""
Local cEmissao	:= ""
Local cDtDigit	:= ""
Local cTipoC		:= ""
Local aStrutTMP1:= {}
Local alCertRet	:= {}
Local aCertPend	:= {}	
Local alDelTits := {}
Local olDlg		:= NIl
Local nlI       := 0
Local nOpcao    := 0 
Local nlOpc		:= 0 
Local nValImp1  := 0
Local nValImp2  := 0
Local nValImp3  := 0
Local nValImp4  := 0
Local nValImp6  := 0
Local nBasImp2  := 0
Local nBasImp3  := 0
Local nBasImp4  := 0
Local nBasImp6  := 0
Local nAlqImp2  := 0
Local nAlqImp3  := 0
Local nAlqImp4  := 0
Local nAlqImp6  := 0
Local lSeek		:= .F.	
Private dDtIni  := Ctod("//")
Private dDtFim  := Ctod("//")
Private cCodIni	:= ""
Private cLojIni	:= ""
Private cCodFim	:= ""
Private cLojFim	:= ""
Private cDocIni	:= ""
Private cSerIni	:= ""
Private cDocFim	:= ""
Private cSerFim	:= ""
Private cpMarca	:= GetMark()
Private nTipOpe		:= 0
Private nTipImp     := 0
Private cNCertIni	:= 0
Private cNCertFim	:= 0
Private nMoeda		:= 1
Private nTxMoeda  	:= 1
Private llMarc	    := .T.
Private apCampos	:= {}
Private aSize		:= MsAdvSize(.T.)

If SX1->(DbSeek(PadR("FISA015E",Len(SX1->X1_GRUPO))+"02")) 
	If Empty(SX1->X1_DEF03)
	   	RecLock("SX1",.F.)
	   	SX1->X1_DEF03:="AMBOS"
		SX1->X1_DEFSPA3:="AMBOS"
		SX1->X1_DEFENG3:="BOTH"		   
	   MsUnLock()
	EndIf	   
Endif 


If Pergunte(clPerg,.T.)
	nTipOpe		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR01,"")//Tipo de Operacao(Equador-Entrada|Saida)
	dDtIni  	:=Iif(cPaisLoc$"EQU|VEN",MV_PAR03,MV_PAR02)//Data Inicial
	dDtFim  	:=Iif(cPaisLoc$"EQU|VEN",MV_PAR04,MV_PAR03)//Data Final
	cCodIni		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR05,MV_PAR04)//Cli/For Inicial|Fornecedor Inicial
	cLojIni		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR06,MV_PAR05)//Loja Inicial
	cCodFim		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR07,MV_PAR06)//Cli/For Final|Fornecedor Final
	cLojFim		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR08,MV_PAR07)//Loja Final
	cDocIni		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR09,MV_PAR08)//Documento Inicial
	cSerIni		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR10,MV_PAR09)//Serie Inicial
	cDocFim		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR11,MV_PAR10)//Documento Final
	cSerFim		:=Iif(cPaisLoc$"EQU|VEN",MV_PAR12,MV_PAR11)//Serie Final
	nOpcao  	:=Iif(cPaisLoc$"EQU|VEN",MV_PAR13,MV_PAR12)//Opcao(Equador-Cadastrar,Re-Imprimir,Excluir|Outros-Imprimir,Re-Imprimir,Excluir)
	nTipImp 	:=Iif(cPaisLoc$"EQU|VEN",MV_PAR02,MV_PAR01) //Tipo de Imposto(Equador-IVA|IR|Ambos,Outros-IVA|ICA|Fonte)
	cNCertIni	:=Iif(cPaisLoc$"EQU|VEN",MV_PAR14,MV_PAR13)//Numero Certificado Inicial
	cNCertFim	:=Iif(cPaisLoc$"EQU|VEN",MV_PAR15,MV_PAR13)//Numero Certificado Final
	
	If cPaisLoc == "VEN"
		nOpcao := 3
	EndIf
	//Equador-Cadastrar|Outos Paises-Imprimir	
	If nOpcao == 1
		clQryTl := ""
		If cPaisLoc=="EQU"     
			//1-Entrada|2-Saida
			If nTipOpe==1
				cPref:="D1"			
			Else
				cPref:="D2"
			Endif
			clQryTl += " SELECT DISTINCT '  ' AS OK "
			clQryTl += ", "+cPref+"_CONCEPT CONCEPT "
			clQryTl += ", "+cPref+"_DOC DOC "
			clQryTl += ", "+cPref+"_SERIE SERIE "
			If nTipOpe==2//Saida
				clQryTl += ", "+cPref+"_CLIENTE CLIFOR "
    		Else
				clQryTl += ", "+cPref+"_FORNECE CLIFOR "
			Endif
			clQryTl += ", "+cPref+"_LOJA LOJA "
			clQryTl += ", "+cPref+"_EMISSAO EMISSAO "
			clQryTl += ", "+cPref+"_DTDIGIT DTDIGIT "
			clQryTl += ", "+cPref+"_ESPECIE ESPECIE "
			clQryTl += ", "+cPref+"_TES TES "			
			If nTipImp == 1 .Or. nTipImp == 3
				clQryTl += ",  "+cPref+"_VALIMP2 VALIMP2 "//IVA 30%
				clQryTl += ",  "+cPref+"_VALIMP3 VALIMP3 "//IVA 70%
				clQryTl += ",  "+cPref+"_VALIMP4 VALIMP4 "//IVA 100%
				clQryTl += ",  "+cPref+"_BASIMP2 BASIMP2 "//IVA 30%
				clQryTl += ",  "+cPref+"_BASIMP3 BASIMP3 "//IVA 70%
				clQryTl += ",  "+cPref+"_BASIMP4 BASIMP4 "//IVA 100%
				clQryTl += ",  "+cPref+"_ALQIMP2 ALQIMP2 "//IVA 30%
				clQryTl += ",  "+cPref+"_ALQIMP3 ALQIMP3 "//IVA 70%
				clQryTl += ",  "+cPref+"_ALQIMP4 ALQIMP4 "//IVA 100%
			Endif	
			If nTipImp == 2 .Or. nTipImp == 3
				clQryTl += ", "+cPref+"_VALIMP6 VALIMP6 "//IR
				clQryTl += ", "+cPref+"_BASIMP6 BASIMP6 "//IR
				clQryTl += ", CCR_ALIQ ALQIMP6 "
			EndIf                          
			clQryTl += ", "+cPref+"_TOTAL TOTAL "
			clQryTl += ", "+cPref+"_VALIMP1 VALIMP1 "			
			If nTipOpe==2//Saida				           
				clQryTl += " FROM "+RetSqlName("SD2")+" SD2 "
			Else                                 
				clQryTl += " FROM "+RetSqlName("SD1")+" SD1 "			
			Endif	                             
			clQryTl += " LEFT JOIN "+RetSqlName("SFE")+" SFE"
			clQryTl += " ON SFE.D_E_L_E_T_ = ' '"
			clQryTl += " AND FE_FILIAL = '" + xFilial("SFE") + "'"
			If  nTipOpe==2//Saida
				clQryTl += " AND FE_CLIENTE	= "+cPref+"_CLIENTE "
				clQryTl += " AND FE_LOJCLI	= "+cPref+"_LOJA "				
			Else
				clQryTl += " AND FE_FORNECE	= "+cPref+"_FORNECE "			
				clQryTl += " AND FE_LOJA	= "+cPref+"_LOJA "				
			Endif 
			If nTipImp == 1	 
				clQryTl += " AND FE_TIPO	= 'I' "  
			ElseIf nTipImp == 2	
				clQryTl += " AND FE_TIPO	= 'R' "  			
			EndIf
			clQryTl += " AND FE_NFISCAL	= "+cPref+"_DOC "
			clQryTl += " AND FE_SERIE	= "+cPref+"_SERIE "
			
			clQryTl += " AND FE_CONCEPT  = "+cPref+"_CONCEPT "
			
			clQryTl += " AND FE_TES  = "+cPref+"_TES "
			clQryTl += " INNER JOIN "+RetSqlName("SF3")+" SF3"
			clQryTl += " ON SF3.D_E_L_E_T_ = ' '"
			clQryTl += " AND F3_FILIAL = '" +xFilial("SF3")+"'"
			If nTipOpe==2//Saida
				clQryTl += " AND F3_CLIEFOR = "+cPref+"_CLIENTE "
			Else
				clQryTl += " AND F3_CLIEFOR = "+cPref+"_FORNECE "			
			Endif	
			clQryTl += " AND F3_ESPECIE	 NOT LIKE 'NC%'"			
			clQryTl += " AND F3_NFISCAL	= "+cPref+"_DOC "
			clQryTl += " AND F3_SERIE	= "+cPref+"_SERIE "
			If nTipImp == 2
				clQryTl += " AND F3_CONCEPT	= "+cPref+"_CONCEPT    
			EndIf
			clQryTl += " LEFT JOIN "+RetSqlName("SF4")+" SF4 "
			clQryTl += " ON SF4.D_E_L_E_T_ = ' ' "
			clQryTl += " AND F4_FILIAL	= F3_FILIAL "
			clQryTl += " AND F4_CODIGO	= F3_TES "
			//clQryTl += " AND F4_CF 		= F3_CFO "
			clQryTl += " LEFT JOIN "+RetSqlName("CCR")+" CCR ON "
			clQryTl += " CCR.D_E_L_E_T_ = ' ' "  
			clQryTl += " AND CCR_CONCEP	= "+cPref+"_CONCEPT "
			clQryTl += " WHERE S"+cPref+".D_E_L_E_T_ = ' '"
			clQryTl += " AND "+cPref+"_EMISSAO BETWEEN'"+dtos(dDtIni)+"' AND '"+dtos(dDtFim)+"'"
			clQryTl += " AND "+cPref+"_FILIAL = '" +xFilial("SF1")+"'"
			If nTipOpe==2//Saida
				clQryTl += " AND "+cPref+"_CLIENTE BETWEEN '"+cCodIni+"' AND '"+cCodFim+"'"
			Else	                                                                
				clQryTl += " AND "+cPref+"_FORNECE BETWEEN '"+cCodIni+"' AND '"+cCodFim+"'"
			Endif	
			clQryTl += " AND "+cPref+"_LOJA BETWEEN '"+cCodIni+"' AND '"+cLojFim+"'"
			clQryTl += " AND "+cPref+"_DOC BETWEEN '"+cDocIni+"' AND '"+cDocFim+"'"
			clQryTl += " AND "+cPref+"_SERIE BETWEEN '"+cSerIni+"' AND '"+cSerFim+"'"				                          
			If nTipImp == 1
				clQryTl += " AND ("+cPref+"_VALIMP2 >0 OR "+cPref+"_VALIMP3 >0 OR "+cPref+"_VALIMP4 >0) "
			ElseIf nTipImp == 2
				clQryTl += " AND "+cPref+"_VALIMP6 >0 "
			ElseIf nTipImp == 3                 
				clQryTl += " AND ("+cPref+"_VALIMP2 >0 OR "+cPref+"_VALIMP3 >0 OR "+cPref+"_VALIMP4 >0 OR "+cPref+"_VALIMP6 >0) " 
			Endif
			If nTipOpe==2//Saida
				clQryTl += " AND FE_CLIENTE IS NULL "                                                            
				clQryTl += " AND FE_LOJCLI IS NULL "
			Else
				clQryTl += " AND FE_FORNECE IS NULL "
				clQryTl += " AND FE_LOJA IS NULL "
			Endif
			clQryTl += " AND FE_NFISCAL IS NULL "
			clQryTl += " AND FE_SERIE IS NULL "
			If nTipOpe==2//Saida
				clQryTl += " ORDER BY "+cPref+"_CLIENTE "
			Else
				clQryTl += " ORDER BY "+cPref+"_FORNECE "
			Endif
			clQryTl += ", "+cPref+"_LOJA "
			clQryTl += ", "+cPref+"_DOC "			
			clQryTl += ", "+cPref+"_SERIE "         
			clQryTl += ", "+cPref+"_EMISSAO "
			clQryTl += ", "+cPref+"_DTDIGIT "
			clQryTl += ", "+cPref+"_ESPECIE "

			
			cArqTMP1:=""
			aStrutTMP1:={}
			
			AADD(aStrutTMP1,{"OK" 	        	,"C",002,0})   
			AADD(aStrutTMP1,{cPref+"_CONCEPT" 	,"C",TamSx3(cPref+"_CONCEPT")[1],0})   
			AADD(aStrutTMP1,{cPref+"_DOC" 		,"C",TamSx3(cPref+"_DOC")[1],0})
			AADD(aStrutTMP1,{cPref+"_SERIE"	    ,"C",TamSx3(cPref+"_SERIE")[1],0})
			AADD(aStrutTMP1,{cPref+"_ESPECIE"	,"C",TamSx3(cPref+"_ESPECIE")[1],0}) 
			If cPref=="D1"			
				AADD(aStrutTMP1,{cPref+"_CLIFOR"    ,"C",TamSx3("F1_FORNECE")[1],0})
			Else
				AADD(aStrutTMP1,{cPref+"_CLIFOR"    ,"C",TamSx3("F2_CLIENTE")[1],0})
			EndIf
			AADD(aStrutTMP1,{cPref+"_LOJA"		,"C",TamSx3(cPref+"_LOJA")[1],0})
			AADD(aStrutTMP1,{cPref+"_EMISSAO"	,"C",TamSx3(cPref+"_EMISSAO")[1],0})
			AADD(aStrutTMP1,{cPref+"_DTDIGIT"	,"C",TamSx3(cPref+"_DTDIGIT")[1],0})			
			AADD(aStrutTMP1,{cPref+"_TES"	    ,"C",TamSx3(cPref+"_TES")[1],0})			
			AADD(aStrutTMP1,{cPref+"_VALIMP1"	,"N",TamSx3(cPref+"_VALIMP1")[1],2})
			If nTipImp == 1 .Or. nTipImp == 3
				AADD(aStrutTMP1,{cPref+"_VALIMP2"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_VALIMP3"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_VALIMP4"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_BASIMP1"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_BASIMP3"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_BASIMP4"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_ALQIMP2"   ,"N",006,2})
				AADD(aStrutTMP1,{cPref+"_ALQIMP3"   ,"N",006,2})
				AADD(aStrutTMP1,{cPref+"_ALQIMP4"   ,"N",006,2})								
			Endif
			If nTipImp == 2 .Or. nTipImp == 3			
				AADD(aStrutTMP1,{cPref+"_VALIMP6"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_BASIMP6"	,"N",014,2})
				AADD(aStrutTMP1,{cPref+"_ALQIMP6"   ,"N",006,2})				
			Endif	
			AADD(aStrutTMP1,{cPref+"_TOTAL"	,"N",013,2})

		Else  // OUTROS PAISES

			If cPaisLoc ='COL'
				clQryTl := "SELECT '  ' AS OK , F1_DOC , F1_SERIE , F1_FORNECE , F1_LOJA , F1_EMISSAO , F1_DTDIGIT , F1_VALBRUT ," 
				clQryTl += "F3_VALIMP1 F1_VALIMP1 , F3_VALIMP2 F1_VALIMP2 , F3_VALIMP7 F1_VALIMP7, "
				clQryTl += "F3_VALIMP4 F1_VALIMP4 , F3_BASIMP1 F1_BASIMP1 , F3_BASIMP4 F1_BASIMP4 , F3_BASIMP7 F1_BASIMP7 , F3_ALQIMP2 ," 
				clQryTl += "F3_ALQIMP4 , F3_ALQIMP7 , F4_TIPORET, F3_CFO, F_TIPO, F3_ESPECIE FROM ("  
			Else
				clQryTl := ""
			EndIf
			clQryTl += " SELECT '  ' AS OK "
			clQryTl += ", F1_DOC "
			clQryTl += ", F1_SERIE "
			clQryTl += ", F1_FORNECE "
			clQryTl += ", F1_LOJA "
			clQryTl += ", F1_EMISSAO "
			clQryTl += ", F1_DTDIGIT "
			clQryTl += ", F1_VALBRUT "
         If cPaisLoc ='COL'
         		clQryTl += ", F3_VALIMP1 "
				clQryTl += ", F3_VALIMP2 "
				clQryTl += ", F3_VALIMP7 "
				clQryTl += ", F3_VALIMP4 "
				clQryTl += ", F3_BASIMP1 "
				clQryTl += ", F3_BASIMP4 "                                                                                   
				clQryTl += ", F3_BASIMP7 "
         Else   
				clQryTl += ", F1_VALIMP1 "
				clQryTl += ", F1_VALIMP2 "
				clQryTl += ", F1_VALIMP7 "
				clQryTl += ", F1_VALIMP4 "
				clQryTl += ", F1_BASIMP1 "
				clQryTl += ", F1_BASIMP4 "                                                                                   
				clQryTl += ", F1_BASIMP7 "
			EndIf

			clQryTl += ", F3_ALQIMP2 "
			clQryTl += ", F3_ALQIMP4 "
			clQryTl += ", F3_ALQIMP7 "

			clQryTl += ", F4_TIPORET "
			If cPaisLoc = 'COL'
				clQryTl += ", F3_CFO "
				clQryTl += ", '1' F_TIPO "
				clQryTl += ", F3_ESPECIE "
			EndIf
			clQryTl += " FROM "+RetSqlName("SF1")+" SF1"

			
			clQryTl += " INNER JOIN "+RetSqlName("SF3")+" SF3"
			clQryTl += " ON SF3.D_E_L_E_T_ = ' '"
			clQryTl += " AND F3_FILIAL = '" +xFilial("SF3")+"'"
			clQryTl += " AND F3_CLIEFOR = F1_FORNECE "
			clQryTl += " AND F3_LOJA	= F1_LOJA "
			clQryTl += " AND F3_NFISCAL	= F1_DOC "
			clQryTl += " AND F3_SERIE	= F1_SERIE "
			
			If cPaisLoc == 'COL'
			//NDP = Nota de débito Proveedor. NCI = Nota de crédito Interna
				clQryTl += " AND F3_ESPECIE IN ('"+PADR("NF",TamSx3("F3_ESPECIE")[1])+"','"+PADR("NDP",TamSx3("F3_ESPECIE")[1])+"', '"+PADR("NCI",TamSx3("F3_ESPECIE")[1])+"')  "
			EndIf
					
			If MV_PAR01 == 1
				clQryTl += " AND F3_VALIMP2 >0 " 
			ElseIf MV_PAR01 == 2
				clQryTl += " AND F3_VALIMP7 >0 "
			Else                                                    
				clQryTl += " AND F3_VALIMP4 >0 "  
			EndIf

			clQryTl += " LEFT JOIN "+RetSqlName("SFE")+" SFE"
			clQryTl += " ON SFE.D_E_L_E_T_ = ' '"
			clQryTl += " AND FE_FILIAL = '" + xFilial("SFE") + "'"        
		   
			If MV_PAR01 == 1   .And. cPaisLoc=="COL"    
					clQryTl += " AND FE_TIPO = 'I' "
			ElseIf MV_PAR01 == 2    .And. cPaisLoc=="COL"    
					clQryTl += " AND FE_TIPO = 'C' "
			ElseIf MV_PAR01 == 3    .And. cPaisLoc=="COL"
					clQryTl += " AND FE_TIPO = 'F' "
			EndIf
			
			clQryTl += " AND FE_FORNECE	= F1_FORNECE "
			clQryTl += " AND FE_LOJA	= F1_LOJA "
			clQryTl += " AND FE_NFISCAL	= F1_DOC "
			clQryTl += " AND FE_SERIE	= F1_SERIE "   

			clQryTl += " LEFT JOIN "+RetSqlName("SF4")+" SF4"
			clQryTl += " ON SF4.D_E_L_E_T_ = ' ' "
			clQryTl += " AND F4_FILIAL	= F3_FILIAL " 
			clQryTl += " AND F4_CODIGO	= F3_TES "
			// clQryTl += " AND F4_CF 		= F3_CFO "
			clQryTl += " WHERE SF1.D_E_L_E_T_ = ' '"
			clQryTl += " AND F1_EMISSAO BETWEEN'"+dtos(MV_PAR02)+"' AND '"+dtos(MV_PAR03)+"'"
			clQryTl += " AND F1_FILIAL = '" +xFilial("SF1")+"'"
			If MV_PAR01 == 1
				clQryTl += " AND F1_VALIMP2 >0 "  
			ElseIf MV_PAR01 == 2
				clQryTl += " AND F1_VALIMP7 >0 "
			Else
				clQryTl += " AND F1_VALIMP4 >0 "
			EndIf

			clQryTl += " AND F1_FORNECE >= '"	+ MV_PAR04 +"'"
			clQryTl += " AND F1_LOJA >= '" 		+ MV_PAR05 +"'"

			clQryTl += " AND F1_FORNECE <= '" 	+ MV_PAR06 +"'"
			clQryTl += " AND F1_LOJA <= '" 		+ MV_PAR07 +"'"

			clQryTl += " AND F1_DOC >= '" 	+ MV_PAR08 +"'"
			clQryTl += " AND F1_SERIE >= '" + MV_PAR09 +"'"

			clQryTl += " AND F1_DOC <= '" 	+ MV_PAR10 +"'"
			clQryTl += " AND F1_SERIE <= '" + MV_PAR11 +"'"

			clQryTl += " AND FE_FORNECE IS NULL "
			clQryTl += " AND FE_LOJA IS NULL "
			clQryTl += " AND FE_NFISCAL IS NULL "
			clQryTl += " AND FE_SERIE IS NULL "

			If cPaisLoc ='COL' // Asigna union a query
				clQryTl += FISA15F2()
			EndIF
			
			clQryTl += " ORDER BY F1_FORNECE "
			clQryTl += ", F1_LOJA "
			If MV_PAR01 == 1
				clQryTl += ", F3_ALQIMP2 "  
			ElseIf MV_PAR01 == 2
				clQryTl += ", F3_ALQIMP7 "	
			Else
				clQryTl += ", F3_ALQIMP4 "
			EndIf
			
			If cPaisLoc ='COL'
				clQryTl += ", F_TIPO"
			EndIf
			

		Endif		    
	
		clQryTl	:= ChangeQuery(clQryTl)
		
		If Select("TMP")>0
			DbSelectArea("TMP")
			TMP->(dbCloseArea())
		Endif
		      
		TcQuery clQryTl New Alias "TMP"
		
		If TMP->(!Eof())
			If cPaisLoc=="EQU" 
				If Select("TMP1")>0
					DbSelectArea("TMP1")
					TMP1->(DbCloseArea())
				Endif
				
				cArqTMP1	:=	CriaTrab(aStrutTMP1)
				dbUseArea(.T.,__LocalDriver,cArqTMP1,"TMP1")	

				DbSelectArea("TMP")
				TMP->(DbGoTop())				
				Do While TMP->(!Eof())
					nMoeda	:= 1
					nTxMoeda:= 1
					If cPref=="D1"
						DbSelectArea("SF1")
						SF1->(DbSetOrder(1))//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA
						SF1->(DbGoTop())						
						If DbSeek(xFilial("SF1")+AvKey(TMP->DOC,"F1_DOC")+AvKey(TMP->SERIE,"F1_SERIE")+AvKey(TMP->CLIFOR,"F1_FORNECE")+AvKey(TMP->LOJA,"F1_LOJA"))
							nMoeda	:=SF1->F1_MOEDA
							nTxMoeda:=SF1->F1_TXMOEDA
						Endif
					Else
						DbSelectArea("SF2")
						SF2->(DbSetOrder(1))//F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F1_LOJA
						SF2->(DbGoTop())						
						If DbSeek(xFilial("SF2")+AvKey(TMP->DOC,"F2_DOC")+AvKey(TMP->SERIE,"F2_SERIE")+AvKey(TMP->CLIFOR,"F2_CLIENTE")+AvKey(TMP->LOJA,"F2_LOJA"))
							nMoeda	:=SF2->F2_MOEDA
							nTxMoeda:=SF2->F2_TXMOEDA
						Endif
					Endif					

					cNumDoc	:= TMP->DOC
					cSerie	:= TMP->SERIE
					cCliFor	:= TMP->CLIFOR
					cLoja	:= TMP->LOJA
					cEspecie:= TMP->ESPECIE
					cConcept:= TMP->CONCEPT
					cTes    := TMP->TES
					cEmissao:= Substr(TMP->EMISSAO,7,2)+"/"+Substr(TMP->EMISSAO,5,2)+"/"+Substr(TMP->EMISSAO,1,4)
					cDtDigit:= Substr(TMP->DTDIGIT,7,2)+"/"+Substr(TMP->DTDIGIT,5,2)+"/"+Substr(TMP->DTDIGIT,1,4)
                    nAlqImp2:= 0
                    nAlqImp3:= 0
                    nAlqImp4:= 0
                    nAlqImp6:= 0
                    nValImp1:= 0
                    nValImp2:= 0
                    nValImp3:= 0
                    nValImp4:= 0
                    nValImp6:= 0
                    nBasImp2:= 0
    					nBasImp3:= 0
                    nBasImp4:= 0
                    nBasImp6:= 0
                    nTotal  := 0                   
					Do While TMP->(!Eof()) .And. ;
					Alltrim(cNumDoc)+Alltrim(cSerie)+Alltrim(cCliFor)+Alltrim(cLoja)+Alltrim(cConcept)==;
					Alltrim(TMP->DOC)+Alltrim(TMP->SERIE)+Alltrim(TMP->CLIFOR)+Alltrim(TMP->LOJA)+Alltrim(TMP->CONCEPT)
                        nValImp1+=TMP->VALIMP1
               			If nTipImp == 1 .Or. nTipImp == 3			
               				If TMP->VALIMP2>0
			                    nAlqImp2:= TMP->ALQIMP2
			                    nValImp2+=TMP->VALIMP2 
		                        nBasImp2+=TMP->BASIMP2			                    
			                Endif          
               				If TMP->VALIMP3>0
			                    nAlqImp3:= TMP->ALQIMP3
		                        nValImp3+=TMP->VALIMP3			                    
			     				nBasImp3+=TMP->BASIMP3		                        
			                Endif    
               				If TMP->VALIMP4>0
         			           	nAlqImp4:= TMP->ALQIMP4
		           				nValImp4+=TMP->VALIMP4         			           
		                        nBasImp4+=TMP->BASIMP4		           				
         			        Endif   
                        Endif
               			If nTipImp == 2 .Or. nTipImp == 3			
		                    nAlqImp6:=TMP->ALQIMP6
	                        nValImp6+=TMP->VALIMP6
		                    nBasImp6+=TMP->BASIMP6
						Endif
                        nTotal+=TMP->TOTAL
                        
						TMP->(DbSkip())
					End                

					RecLock("TMP1",.T.)
					TMP1->&(cPref+"_OK")	  := ' '
					TMP1->&(cPref+"_CONCEPT") := cConcept
					TMP1->&(cPref+"_DOC")     := cNumDoc
					TMP1->&(cPref+"_SERIE")   := cSerie
					TMP1->&(cPref+"_ESPECIE") := cEspecie
					TMP1->&(cPref+"_CLIFOR")  := cCliFor
					TMP1->&(cPref+"_LOJA")    := cLoja
					TMP1->&(cPref+"_EMISSAO") := cEmissao
					TMP1->&(cPref+"_DTDIGIT") := cDtDigit
					TMP1->&(cPref+"_TES") 	  := cTes
					TMP1->&(cPref+"_VALIMP1") := Iif(nTXMoeda==1,nValImp1,xMoeda(nValImp1,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_VALIMP2") := Iif(nTXMoeda==1,nValImp2,xMoeda(nValImp2,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_VALIMP3") := Iif(nTXMoeda==1,nValImp3,xMoeda(nValImp3,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_VALIMP4") := Iif(nTXMoeda==1,nValImp4,xMoeda(nValImp4,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_VALIMP6") := Iif(nTXMoeda==1,nValImp6,xMoeda(nValImp6,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_BASIMP2") := Iif(nTXMoeda==1,nBasImp2,xMoeda(nBasImp2,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_BASIMP3") := Iif(nTXMoeda==1,nBasImp3,xMoeda(nBasImp3,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_BASIMP4") := Iif(nTXMoeda==1,nBasImp4,xMoeda(nBasImp4,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_BASIMP6") := Iif(nTXMoeda==1,nBasImp6,xMoeda(nBasImp6,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->&(cPref+"_ALQIMP2") := nAlqImp2
					TMP1->&(cPref+"_ALQIMP3") := nAlqImp3
					TMP1->&(cPref+"_ALQIMP4") := nAlqImp4
					TMP1->&(cPref+"_ALQIMP6") := Iif(nValImp6>0,nAlqImp6,0)
					TMP1->&(cPref+"_TOTAL")   := Iif(nTXMoeda==1,nTotal  ,xMoeda(nTotal  ,nMoeda,1,Stod(TMP->EMISSAO),5,nTXMoeda,MsDecimais(1)))
					TMP1->(MsUnlock())
    			End
			Else
				TCSetField("TMP","F1_VALIMP1","N",TamSx3("F1_VALIMP1")[1]	,TamSx3("F1_VALIMP1")[2])
				TCSetField("TMP","F1_VALIMP2","N",TamSx3("F1_VALIMP2")[1]	,TamSx3("F1_VALIMP2")[2])
				TCSetField("TMP","F1_VALIMP4","N",TamSx3("F1_VALIMP4")[1]	,TamSx3("F1_VALIMP4")[2])
				TCSetField("TMP","F1_VALIMP7","N",TamSx3("F1_VALIMP7")[1]	,TamSx3("F1_VALIMP7")[2])
				TCSetField("TMP","F1_BASIMP1","N",TamSx3("F1_BASIMP1")[1]	,TamSx3("F1_BASIMP1")[2])
				TCSetField("TMP","F1_BASIMP4","N",TamSx3("F1_BASIMP4")[1]	,TamSx3("F1_BASIMP4")[2])
				TCSetField("TMP","F1_BASIMP7","N",TamSx3("F1_BASIMP7")[1]	,TamSx3("F1_BASIMP7")[2])
				TCSetField("TMP","F1_VALBRUT","N",TamSx3("F1_VALBRUT")[1]	,TamSx3("F1_VALBRUT")[2])
				TCSetField("TMP","F1_EMISSAO","D")
				TCSetField("TMP","F1_DTDIGIT","D")
				
				
			Endif
			

			If cPaisLoc=="EQU" 
				DbSelectArea("TMP1")
				TMP1->(DbGoTop())			

				aAdd(apCampos,{cPref+"_OK"			, , ""		,""	,,})				
				aAdd(apCampos,{cPref+"_DOC"			, , STR0001	,""	,,}) // "Fatura"
				aAdd(apCampos,{cPref+"_SERIE"		, , STR0002	,""	,,}) // "Séire"
				aAdd(apCampos,{cPref+"_ESPECIE"		, , STR0022,"" ,,}) // "Especie"
				aAdd(apCampos,{cPref+"_CLIFOR"     	, ,Iif(nTipOpe==1,STR0003,STR0023),""	,,})// "Fornecedor"|"Cliente"
				aAdd(apCampos,{cPref+"_LOJA"	    , , STR0004	,""	,,}) // "Loja"
				aAdd(apCampos,{cPref+"_EMISSAO"		, , STR0005	,""	,,}) // "Emissão"
				aAdd(apCampos,{cPref+"_DTDIGIT"		, , STR0006	,"" ,,}) // "Entrada"
				aAdd(apCampos,{cPref+"_CONCEPT"		, , STR0024	,"" ,,}) // "Concepto"
				aAdd(apCampos,{cPref+"_TES"		    , , STR0050	,"" ,,}) // "Tes"				
				aAdd(apCampos,{cPref+"_TOTAL "	    , , STR0007	,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_TOTAL"),TamSx3(cPref+"_TOTAL")[1],TamSx3(cPref+"_TOTAL")[2]	}) // "Valor Fatura"				
				clDescImp:=""
				If nTipImp == 1 .OR. nTipImp == 3
					clDescImp	+= STR0008	// "Retenção IVA"
					aAdd(apCampos,{cPref+"_BASIMP2"	, ,STR0026 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_BASIMP2"),TamSx3(cPref+"_BASIMP2")[1],TamSx3(cPref+"_BASIMP2")[2]	})//"Bs.IVA 30%" 
					aAdd(apCampos,{cPref+"_ALQIMP2"	, ,STR0027 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_ALQIMP2"),TamSx3(cPref+"_ALQIMP2")[1],TamSx3(cPref+"_ALQIMP2")[2]	})//"Alq.IVA 30%"
					aAdd(apCampos,{cPref+"_VALIMP2"	, ,STR0028 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_VALIMP2"),TamSx3(cPref+"_VALIMP2")[1],TamSx3(cPref+"_VALIMP2")[2]	})//"Vlr.IVA 30%"
					aAdd(apCampos,{cPref+"_BASIMP3"	, ,STR0029 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_BASIMP3"),TamSx3(cPref+"_BASIMP3")[1],TamSx3(cPref+"_BASIMP3")[2]	})//"Bs.IVA 70%" 
					aAdd(apCampos,{cPref+"_ALQIMP3"	, ,STR0030 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_ALQIMP3"),TamSx3(cPref+"_ALQIMP3")[1],TamSx3(cPref+"_ALQIMP3")[2]	})//"Alq.IVA 70%"
					aAdd(apCampos,{cPref+"_VALIMP3"	, ,STR0031 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_VALIMP3"),TamSx3(cPref+"_VALIMP3")[1],TamSx3(cPref+"_VALIMP3")[2]	})//"Vlr.IVA 70%"
					aAdd(apCampos,{cPref+"_BASIMP4"	, ,STR0032 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_BASIMP4"),TamSx3(cPref+"_BASIMP4")[1],TamSx3(cPref+"_BASIMP4")[2]	})//"Bs.IVA 100%" 
					aAdd(apCampos,{cPref+"_ALQIMP4"	, ,STR0033 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_ALQIMP4"),TamSx3(cPref+"_ALQIMP4")[1],TamSx3(cPref+"_ALQIMP4")[2]	})//"Alq.IVA 70%"
					aAdd(apCampos,{cPref+"_VALIMP4"	, ,STR0034 ,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_VALIMP4"),TamSx3(cPref+"_VALIMP4")[1],TamSx3(cPref+"_VALIMP4")[2]	})//"Vlr.IVA 100%"
				Endif	
				If nTipImp == 2 .OR. nTipImp == 3
					If !Empty(clDescImp)
						clDescImp	+= Space(1)+"-"+Space(1)
					Endif
					clDescImp	+= STR0025	// "Retenção IR"                                                                                                                  
					aAdd(apCampos,{cPref+"_BASIMP6"	, ,STR0047,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_BASIMP6"),TamSx3(cPref+"_BASIMP6")[1],TamSx3(cPref+"_BASIMP6")[2]	})//"Bs.IR%" 					
					aAdd(apCampos,{cPref+"_ALQIMP6"	, ,STR0048,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_ALQIMP6"),TamSx3("CCR_ALIQ")[1],TamSx3("CCR_ALIQ")[2]	})//"Alq.IR%" 
					aAdd(apCampos,{cPref+"_VALIMP6"	, ,STR0049,Pesqpict(Iif(nTipOpe==1,"SD1","SD2"),cPref+"_VALIMP6"),TamSx3(cPref+"_VALIMP6")[1],TamSx3(cPref+"_VALIMP6")[2]	})//"Vlr.IR%" 
				EndIf
			Else
				cTmp := CriaTrab(Nil,.F.)
				Copy To &cTmp
			
				If Select("TMP1")>0
					DbSelectArea("TMP1")
					TMP1->(DbCloseArea())
				Endif
				DbUseArea(.T.,,cTmp,"TMP1",.F.,.F.)
			
				aAdd(apCampos,{"OK"			, , ""		,""	,,})
				aAdd(apCampos,{"F1_DOC"		, , STR0001	,""	,,}) // "Fatura"
				aAdd(apCampos,{"F1_SERIE"	, , STR0002	,""	,,}) // "Séire"
				aAdd(apCampos,{"F1_FORNECE"	, , STR0003	,""	,,}) // "Fornecedor"
				aAdd(apCampos,{"F1_LOJA"	, , STR0004	,""	,,}) // "Loja"
				aAdd(apCampos,{"F1_EMISSAO"	, , STR0005	,""	,,}) // "Emissão"
				aAdd(apCampos,{"F1_DTDIGIT"	, , STR0006	,"" ,,}) // "Entrada"
				aAdd(apCampos,{"F1_VALBRUT"	, , STR0007	,Pesqpict("SF1","F1_VALBRUT"),TamSx3("F1_VALBRUT")[1],TamSx3("F1_VALBRUT")[2]	}) // "Valor Fatura"
				If nTipImp == 1
					clDescImp	:= STR0008	// "Retenção IVA"
				ElseIf nTipImp == 2
					clDescImp	:= STR0009	// "Retenção ICA"
				Else
					clDescImp	:= STR0010	// "Retenção Fonte"
				EndIf
				aAdd(apCampos,{"F1_VALIMP2"	, , STR0008	,Pesqpict("SF1","F1_VALIMP2"),TamSx3("F1_VALIMP2")[1],TamSx3("F1_VALIMP2")[2]	}) // "Retenção IVA"
				aAdd(apCampos,{"F1_VALIMP7"	, , STR0009	,Pesqpict("SF1","F1_VALIMP7"),TamSx3("F1_VALIMP7")[1],TamSx3("F1_VALIMP7")[2]	}) // "Retenção ICA"
				aAdd(apCampos,{"F1_VALIMP4"	, , STR0010	,Pesqpict("SF1","F1_VALIMP4"),TamSx3("F1_VALIMP4")[1],TamSx3("F1_VALIMP4")[2]	}) // "Retenção Fonte"
			Endif
		Else
			If cPaisLoc=="EQU" 
				If nTipOpe==1//Entrada
					Aviso(STR0035,STR0037,{STR0021})//"Certificado de Retencao Entrada"###"As Notas Fiscais de acordo com os parametros nao foi encontrado na base de dados. "###"OK"
				Else
					Aviso(STR0036,STR0037,{STR0021})//"Certificado de Retencao Saida"###"As Notas Fiscais de acordo com os parametros nao foi encontrado na base de dados. "###"OK"
				Endif
				Return         
			Endif
		Endif
		Define MsDialog olDlg Title STR0011 From aSize[1],aSize[2] TO aSize[1]+600,aSize[2]+788 Pixel // "Certificados de Retenção"
		@ aSize[1]+5,aSize[2] Group oGrpImps To aSize[1]+280,aSize[2]+384 Label clDescImp Of olDlg Pixel

		oBtALL := tButton():New(aSize[1]+263,aSize[2]		,STR0012,olDlg,{|| FMarca( llMarc)},60,10,,,,.T.) // "Selecionar Todas"
		oBtOFF := tButton():New(aSize[1]+263,aSize[2]+067	,STR0013,olDlg,{|| FMarca(!llMarc)},60,10,,,,.T.) // "Desmarcar Todas"
		//Listagem das Notas Fiscais que estao pendentes de certificado de retencao
		If cPaisLoc=="EQU" .And. nTipOpe==2
			oBtn01 := tButton():New(aSize[1]+263,aSize[2]+320,STR0038,olDlg,{||ImpCertPend()},60,10,,,,.T.)//"Pendentes"
		EndIf
		oBtn02 := SButton():New(aSize[1]+285,aSize[2]+320,1, {|| FGrvCrt(nTipOpe),olDlg:End()	},,.T.)
		oBtn03 := SButton():New(aSize[1]+285,aSize[2]+350,2, {|| olDlg:End()         		},,.T.)
        
  		If Select("TMP1")>0  		      
			olMark:=MsSelect():New("TMP1","OK",,apCampos,,@cpMarca,{aSize[1]+15,aSize[2],aSize[1]+255,aSize[2]+379})
			olMark:oBrowse:lhasMark := .T.
			olMark:oBrowse:lCanAllmark := .F.			
			ACTIVATE MSDIALOG olDlg CENTERED
		Else 
			Aviso(STR0011,STR0037,{STR0021})
			Return
		EndIf	
		
		If Select("TMP1")>0
			TMP1->(dbCloseArea())
			FErase(cTmp+GetDBExtension())
		Endif

		
		
	//Re-Imprimir
	ElseIf nOpcao == 2
		
		clQry := FQrIEc()
		
		If Select("TMP")>0
			DbSelectArea("TMP")
			TMP->(DbCloseArea())
		Endif
		
		TcQuery clQry New Alias "TMP"
		
		TCSetField("TMP","FE_VALBASE","N",TamSx3("F1_BASIMP1")[1]	,TamSx3("F1_BASIMP1")[2])
		TCSetField("TMP","FE_ALIQ"	 ,"N",TamSx3("FE_ALIQ")[1]		,TamSx3("FE_ALIQ")[2]	)
		TCSetField("TMP","FE_VALIMP" ,"N",TamSx3("F1_VALIMP1")[1]	,TamSx3("F1_VALIMP1")[2]	)
		TCSetField("TMP","FE_RETENC" ,"N",TamSx3("F1_VALIMP1")[1]	,TamSx3("F1_VALIMP1")[2]	)
		TCSetField("TMP","FE_EMISSAO","D")
		
		DbSelectArea("TMP")
		TMP->(dbGoTop())
		If TMP->(!EOF())
			While TMP->(!EOF())
				aadd(alCertRet,{TMP->FE_NROCERT,;	// [1]	Numero Certificado
				TMP->FE_EMISSAO,;	// [2]	Data Emissao
				Iif(cPaisLoc=="EQU",Iif(!Empty(TMP->FE_CLIENTE),TMP->FE_CLIENTE,TMP->FE_FORNECE),TMP->FE_FORNECE),; // [3]	Codigo do Fornecedor
				Iif(cPaisLoc=="EQU",Iif(!Empty(TMP->FE_CLIENTE),TMP->FE_LOJCLI ,TMP->FE_LOJA)   ,TMP->FE_LOJA   ),; // [4]	Loja
				TMP->FE_TIPO,;		// [5]	Tipo
				TMP->FE_NFISCAL,;	// [6]	Numero da fatura
				TMP->FE_SERIE,;		// [7]	Serie da fatura
				TMP->FE_VALBASE,;	// [8]	Base de calculo da retenção
				TMP->FE_ALIQ,;		// [9]	Aliquota para o Calculo
				TMP->FE_FILIAL,;	// [10]	Filial que está gerando o certificado
				TMP->FE_VALIMP,;	// [11]	Valor do imposto da retenção
				TMP->FE_RETENC,;	// [12]	Valor da retenção
				TMP->FE_CONCEPT,; 	// [13]	Codigo Fiscal da Operação
				Iif(cPaisLoc=="EQU",TMP->FE_CODRET ,Iif(cPaisLoc=="COL",TMP->FE_CFO,"")),;	// [14]	Codigo Retencao / Colombia Codigo Fiscal
				Iif(cPaisLoc=="EQU",TMP->FE_NUMAUT ,Iif(cPaisLoc=="COL",TMP->FE_TIPDOC,"")),; 	// [15]	Numero Autorizacao /Colombia Tipo doc 1= Entrada 2 =salida
				Iif(cPaisLoc=="EQU" .OR. cPaisLoc=="COL" ,TMP->FE_ESPECIE,""),;   // [16] Espécie da nota
				Iif(cPaisLoc=="EQU",Iif(!Empty(TMP->FE_CLIENTE),"C","F"),"")})   // [17] Tipo (C-Cliente\F-Fornecedor)
				TMP->(DbSkip())
			EndDo
			
			If cPaisLoc=="COL"
				alCertRet := FIS015GR(alCertRet)
			EndIf
			
			If cPaisLoc=="EQU"
				FISR014(alCertRet)
			Else
				If nTipImp == 1 		// IVA
					MATR991(alCertRet)
				ElseIf nTipImp == 2 	// ICA
					MATR993(alCertRet)
				Else 					//Fonte
					MATR992(alCertRet)
				EndIf
			Endif
		Else
			Aviso(STR0011,STR0014+;// "Certificados de Retenção"###"O certificado de retenção informado não foi encontrado na base de dados."###
			IIF(cPaisLoc=="EQU",STR0039,STR0015),;// "Informe um número de certificado existente ou selecione 'Impressão' para gerar um novo certificado"
			{STR0021})// "Ok"
		EndIf    
	//Excluir			
	Else
		clQry := FQrIEc()
		
		If Select("TMP")>0
			DbSelectArea("TMP")
			TMP->(DbCloseArea())
		Endif
		TcQuery clQry New Alias "TMP"
		
		If cPaisLoc$"EQU|VEN"
			cArqTMP1   := ""
			aStrutTMP1 := {}
			apCampos   := {}
			
			aAdd(aStrutTMP1,{"OK"         ,"C",002                    ,0})   
			aAdd(aStrutTMP1,{"FE_NROCERT" ,"C",TamSx3("FE_NROCERT")[1],0})
			aAdd(aStrutTMP1,{"FE_EMISSAO" ,"D",TamSx3("FE_EMISSAO")[1],0})
			If nTipOpe == 1
				aAdd(aStrutTMP1,{"FE_FORNECE" ,"C",TamSx3("FE_FORNECE")[1],0})
				aAdd(aStrutTMP1,{"FE_LOJA"    ,"C",TamSx3("FE_LOJA")[1]   ,0})
			Else
				aAdd(aStrutTMP1,{"FE_CLIENTE" ,"C",TamSx3("FE_CLIENTE")[1],0})
				aAdd(aStrutTMP1,{"FE_LOJCLI"  ,"C",TamSx3("FE_LOJCLI")[1] ,0})
			EndIf
			aAdd(aStrutTMP1,{"FE_NFISCAL" ,"C",TamSx3("FE_NFISCAL")[1],0})
			aAdd(aStrutTMP1,{"FE_SERIE"   ,"C",TamSx3("FE_SERIE")[1]  ,0})
			aAdd(aStrutTMP1,{"FE_TIPO"    ,"C",TamSx3("FE_TIPO")[1]  ,0})
			cArqTMP1 := CriaTrab(aStrutTMP1)
			dbUseArea(.T.,__LocalDriver,cArqTMP1,"TMP1")
			
			dbSelectArea("TMP")
			TMP->(dbGoTop())
			While TMP->(!EOF())
				If RecLock("TMP1",.T.)
					TMP1->OK         := ' '
					TMP1->FE_NROCERT := TMP->FE_NROCERT
					TMP1->FE_EMISSAO := STOD(TMP->FE_EMISSAO)
					If nTipOpe == 1
						TMP1->FE_FORNECE := TMP->FE_FORNECE
						TMP1->FE_LOJA    := TMP->FE_LOJA
					Else
						TMP1->FE_CLIENTE := TMP->FE_CLIENTE
						TMP1->FE_LOJCLI  := TMP->FE_LOJCLI
					EndIf
					TMP1->FE_NFISCAL := TMP->FE_NFISCAL
					TMP1->FE_SERIE   := TMP->FE_SERIE
					TMP1->FE_TIPO    := TMP->FE_TIPO
				EndIf
				TMP->(dbSkip())
			End
			TMP->(dbCloseArea())
			TMP1->(dbGoTop())
			
			If TMP1->(!EOF())
				aAdd(apCampos,{"OK"        , , ""           ,"",,})
				aAdd(apCampos,{"FE_NROCERT", , "Certificado","",,})
				aAdd(apCampos,{"FE_EMISSAO", , "Emissao","",,})
				If nTipOpe == 1
					aAdd(apCampos,{"FE_FORNECE", , "Fornecedor","",,})
					aAdd(apCampos,{"FE_LOJA"   , , "Loja","",,})
				Else
					aAdd(apCampos,{"FE_CLIENTE", , "Cliente","",,})
					aAdd(apCampos,{"FE_LOJCLI" , , "Loja","",,})
				EndIf
				aAdd(apCampos,{"FE_NFISCAL", , "Nota Fiscal","",,})
				aAdd(apCampos,{"FE_SERIE"  , , "Serie","",,})
				
				Define MsDialog olDlg Title STR0011 From aSize[1],aSize[2] TO aSize[1]+600,aSize[2]+788 Pixel // "Certificados de Retenção"
				@ aSize[1]+5,aSize[2]+5 Group oGrpImps To aSize[1]+280,aSize[2]+395 Label clDescImp Of olDlg Pixel
				
				oBtALL := tButton():New(aSize[1]+263,aSize[2]+10,STR0012,olDlg,{|| FMarca( llMarc)},60,10,,,,.T.) // "Selecionar Todas"
				oBtOFF := tButton():New(aSize[1]+263,aSize[2]+75,STR0013,olDlg,{|| FMarca(!llMarc)},60,10,,,,.T.) // "Desmarcar Todas"
				oBtn02 := SButton():New(aSize[1]+285,aSize[2]+340,1, {|| lExc:=.T.,olDlg:End() },,.T.)
				oBtn03 := SButton():New(aSize[1]+285,aSize[2]+370,2, {|| lExc:=.F.,olDlg:End() },,.T.)
				
				olMark:=MsSelect():New("TMP1","OK",,apCampos,,@cpMarca,{aSize[1]+15,aSize[2]+10,aSize[1]+255,aSize[2]+390})
				olMark:oBrowse:lhasMark := .T.
				olMark:oBrowse:lCanAllmark := .F.
				
				ACTIVATE MSDIALOG olDlg CENTERED
			Else
				lExc := .F.
				Aviso(STR0011,STR0014+STR0015,{STR0021})	// "Certificados de Retenção"###
				// "O certificado de retenção informado não foi encontrado na base de dados."###
				// "Informe um número de certificado existente ou selecione 'Impressão' para gerar um novo certificado"
				// "Ok"
			EndIf
			
			If lExc
				lExc := .F.
				dbSelectArea("TMP1")
				TMP1->(dbGoTop())
				While TMP1->(!EOF())
					If !Empty(TMP1->OK)
						dbSelectArea("SFE")
						SFE->(dbGoTop())
						If nTipOpe==1
							cIndice := 'xFilial("SFE")+SFE->FE_FORNECE+SFE->FE_LOJA+SFE->FE_NFISCAL+SFE->FE_SERIE+SFE->FE_TIPO'
							cChave := xFilial("SFE")+TMP1->FE_FORNECE+TMP1->FE_LOJA+TMP1->FE_NFISCAL+TMP1->FE_SERIE+TMP1->FE_TIPO
							SFE->(dbSetOrder(4))//FE_FILIAL+FE_FORNECE+FE_LOJA+FE_NFISCAL+FE_SERIE+FE_TIPO
							SFE->(dbSeek(cChave))
						Else
							cIndice := 'xFilial("SFE")+SFE->FE_CLIENTE+SFE->FE_LOJCLI+SFE->FE_NFISCAL+SFE->FE_SERIE'
							cChave := xFilial("SFE")+TMP1->FE_CLIENTE+TMP1->FE_LOJCLI+TMP1->FE_NFISCAL+TMP1->FE_SERIE
							SFE->(dbSetOrder(8))//FE_FILIAL+FE_CLIENTE+FE_LOJCLI+FE_NFISCAL+FE_SERIE
							SFE->(dbSeek(cChave))
						EndIf
						
						While cChave == &(cIndice)
						
							If SubStr(Dtos(SFE->FE_EMISSAO),1,6)==SubStr(Dtos(dDataBase),1,6)
								If lAviso1
									nlOpc:= Aviso(STR0011,STR0016+STR0017,{STR0019,STR0020})	// "Certificados de Retenção"###
									// "Através desta Opção, a numeração será excluída e os documentos com retenção ficarão disponíveis para a emissão de um novo certificado"
									// " Confirma a exclusão do certificado selecionado?"
									// "Sim"###"Não"
									lAviso1:=.F.
								Endif
							ElseIf SubStr(Dtos(SFE->FE_EMISSAO),1,6)<>SubStr(Dtos(dDataBase),1,6) 	
								If lAviso2
									nlOpc:= Aviso(STR0011,STR0040+STR0041,{STR0019,STR0020})	// "Certificados de Retenção"###
									// "O Certificado a ser excluido esta dentro de outro periodo fiscal e podera ja ter sido entregue ao fornecedor, ou ja ter sido considerado na apuracao do seu mes de emissao."
									// "Mesmo assim confirma a exclusão do certificado selecionado?"
									// "Sim"###"Não"
									lAviso2:=.F.
								Endif
							Endif	
							If nlOpc==1
								If nTipOpe==1 //1-Entrada|2-Saida
									If !(cPaisLoc == "VEN" .and. SFE->FE_ESPECIE == "NCP")
										dbSelectArea("SE2")
										SE2->(dbSetOrder(1))//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
										If SE2->(dbSeek(xFilial("SE2")+AvKey(SFE->FE_SERIE,"E2_PREFIXO")+AvKey(SFE->FE_NFISCAL,"E2_NUM")))
										    
										    alDelTits := {}
											// Verifica se algum título já está baixado
											Do While SE2->(!EOF()) .and. (SE2->E2_FILIAL == xFilial("SE2") .and. SE2->E2_PREFIXO == SFE->FE_SERIE .and. SE2->E2_NUM == SFE->FE_NFISCAL)
		
												If SE2->E2_FORNECE == SFE->FE_FORNECE .and. SE2->E2_LOJA == SFE->FE_LOJA
													If SE2->E2_TIPO == Iif(Alltrim(SFE->FE_TIPO)=="I","IV-","IR-")
								                       	If Empty(SE2->E2_BAIXA)
							                       			aAdd(alDelTits,{SE2->E2_FORNECE;
							                       			               ,SE2->E2_LOJA;
							                       			               ,SE2->E2_PREFIXO;
							                       			               ,SE2->E2_NUM;
							                       			               ,SE2->E2_PARCELA;
							                       			               ,SE2->E2_TIPO})
							                       			lExc := .T.
								                       	Else
								                       		alDelTits := {}
								                       		lExc := .F.
								                       		Exit
														Endif
													EndIf
												EndIf
												SE2->(dbSkip())
											EndDo
											If !lExc
												Aviso(STR0011,STR0042,{STR0021})	// "Certificados de Retenção"###"O Certificado selecionado nao podera ser excluido visto que o titulo de abatimento a que se refere, ja se encontra baixado pelo modulo financeiro?"
											Else
												//Deleta os títulos
												For nlI:=1 To Len(alDelTits)
													dbSelectArea("SE2")
													SE2->(dbSetOrder(6))
													If SE2->(dbSeek(xFilial("SE2")+alDelTits[nlI,1]+alDelTits[nlI,2]+alDelTits[nlI,3]+;
													alDelTits[nlI,4]+alDelTits[nlI,5]+alDelTits[nlI,6]))
														RecLock("SE2",.F.)                                                       
														DbDelete()
														SE2->(MsUnLock())
													EndIf
												Next nlI
											EndIf
											SE2->(dbCloseArea())
									    Endif
									Else
										lExc := .T.
								    EndIf
								Else
									dbSelectArea("SE1")
									SE1->(dbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
									If SE1->(dbSeek(xFilial("SE1")+AvKey(SFE->FE_CLIENTE,"E1_CLIENTE")+AvKey(SFE->FE_LOJCLI,"E1_LOJA")+;
									AvKey(SFE->FE_SERIE,"E1_PREFIXO")+AvKey(SFE->FE_NFISCAL,"E1_NUM")))
									    
									    alDelTits := {}
										// Verifica se algum título já está baixado
										Do While SE1->(!EOF()) .or. (SE1->E1_FILIAL == xFilial("SE1") .and. SE1->E1_CLIENTE == SFE->FE_CLIENTE .and.;
										SE1->E1_LOJA == SFE->FE_LOJCLI .and. SE1->E1_PREFIXO == SFE->FE_SERIE .and. SE1->E1_NUM == SFE->FE_NFISCAL)
	
											If SE1->E1_TIPO == Iif(Alltrim(SFE->FE_TIPO)=="I","IV-","IR-")
						                       	If Empty(SE1->E1_BAIXA)
					                       			aAdd(alDelTits,{SE1->E1_CLIENTE;
					                       			               ,SE1->E1_LOJA;
					                       			               ,SE1->E1_PREFIXO;
					                       			               ,SE1->E1_NUM;
					                       			               ,SE1->E1_PARCELA;
					                       			               ,SE1->E1_TIPO})
					                       			lExc := .T.
						                       	Else
						                       		alDelTits := {}
						                       		lExc := .F.
						                       		Exit
												Endif
											EndIf
											SE1->(dbSkip())
										EndDo
										If !lExc
											Aviso(STR0011,STR0042,{STR0021})	// "Certificados de Retenção"###"O Certificado selecionado nao podera ser excluido visto que o titulo de abatimento a que se refere, ja se encontra baixado pelo modulo financeiro?"
										Else
											//Deleta os títulos
											For nlI:=1 To Len(alDelTits)
												dbSelectArea("SE1")
												SE1->(dbSetOrder(2))
												If SE1->(dbSeek(xFilial("SE1")+alDelTits[nlI,1]+alDelTits[nlI,2]+alDelTits[nlI,3]+;
												alDelTits[nlI,4]+alDelTits[nlI,5]+alDelTits[nlI,6]))
													RecLock("SE1",.F.)                                                       
													DbDelete()
													SE1->(MsUnLock())
												EndIf
											Next nlI
										EndIf
										SE1->(dbCloseArea())
								    Endif
								Endif    
								If lExc
									RecLock("SFE",.F.)
									dbDelete()
									SFE->(MsUnLock())
								Endif
							Endif
						
						     SFE->(dbSkip())
						End
						
					EndIf
					TMP1->(dbSkip())
				End
				If lExc
					Aviso(STR0011,STR0018,{STR0021})	// "Certificados de Retenção"###
					// "Exclusão realizada com sucesso."###
					// "Ok"
				Endif
			EndIf
			If Select("TMP1")>0
				TMP1->(dbCloseArea())
				FErase(cArqTMP1+GetDBExtension())
			EndIf

		Else // Se não for Equador

			If MV_PAR01 == 1   .And. cPaisLoc=="COL"    
				cTipoC := 'I'
			ElseIf MV_PAR01 == 2    .And. cPaisLoc=="COL"    
				cTipoC := 'C'	
			ElseIf MV_PAR01 == 3    .And. cPaisLoc=="COL"
				cTipoC := 'F'	
			EndIf

			dbSelectArea("TMP")
			TMP->(DbGoTop())
			If TMP->(!EOF())
				WHILE TMP->(!EOF())
					DbSelectArea("SFE")
		
					If cpaisLoc == 'COL' 
						SFE->(DbSetOrder(9))//FE_FILIAL+FE_NROCERT+FE_TIPO
						lSeek := DbSeek(xFilial("SFE")+AvKey(TMP->FE_NROCERT,"FE_NROCERT")+cTipoC)
						If lSeek
							lExc:=.F.
							// " Confirma a exclusão do certificado selecionado?"
							nlOpc:= Aviso(STR0011,STR0016+STR0017,{STR0019,STR0020})	// "Certificados de Retenção"###
							Do While SFE->(!Eof()) .And. SFE->FE_NROCERT==TMP->FE_NROCERT .And. SFE->FE_TIPO == cTipoC 
								// "Através desta Opção, a numeração será excluída e os documentos com retenção ficarão disponíveis para a emissão de um novo certificado"
								// "Sim"###"Não"
								If nlOpc == 1
									lExc:=.T.
									RecLock("SFE",.F.)
									dbDelete()
									MsUnLock()
								EndIf
								SFE->(DbSkip())
							EndDo
						EndIf
					Else
						SFE->(DbSetOrder(1))//FE_FILIAL+FE_NROCERT
						lSeek := DbSeek(xFilial("SFE")+AvKey(TMP->FE_NROCERT,"FE_NROCERT"))
						If lSeek
							lExc:=.F.
							// " Confirma a exclusão do certificado selecionado?"
							nlOpc:= Aviso(STR0011,STR0016+STR0017,{STR0019,STR0020})	// "Certificados de Retenção"###
							Do While SFE->(!Eof()) .And. SFE->FE_NROCERT==TMP->FE_NROCERT
								// "Através desta Opção, a numeração será excluída e os documentos com retenção ficarão disponíveis para a emissão de um novo certificado"
								// "Sim"###"Não"
								If nlOpc == 1
									lExc:=.T.
									RecLock("SFE",.F.)
									dbDelete()
									MsUnLock()
								EndIf
								SFE->(DbSkip())
							EndDo
						EndIf
					EndIf
					
					TMP->(dbSkip())
				EndDo 
				
				If lExc
					Aviso(STR0011,STR0018,{STR0021})	// "Certificados de Retenção"###
					// "Exclusão realizada com sucesso."###
					// "Ok"
				Endif
			Else
				Aviso(STR0011,STR0014+STR0015,{STR0021})	// "Certificados de Retenção"###
				// "O certificado de retenção informado não foi encontrado na base de dados."###
				// "Informe um número de certificado existente ou selecione 'Impressão' para gerar um novo certificado"
				// "Ok"
			EndIf
		EndIf
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FMarca   ³ Autor ³ Hermes Ferreira       ³ Data ³16/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca ou Desmarca todas as opções existentes no Browse     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FMarca                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ llMarc - Variavel logica, recebe o TRUE ao clicar no Marc, ³±±
±±³          ³ e FALSE ao desmarcar.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Marca/Desmarca Todos			                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FMarca(llMarc)

	dbSelectArea("TMP1")
	TMP1->(dbGoTop())

	If llMarc
		While TMP1->(!Eof())
			If RecLock("TMP1",.F.)
				Replace TMP1->OK With cpMarca
				MsUnLock()
			EndIf
			TMP1->(dbSkip())
		EndDo
	Else
		While TMP1->(!Eof())
			If RecLock("TMP1",.F.)
				Replace TMP1->OK With Space(2)
				MsUnLock()
			EndIf
			TMP1->(dbSkip())
		EndDo
	EndIf

	TMP1->(dbGoTop())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FGrvCrt  ³ Autor ³ Hermes Ferreira       ³ Data ³16/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os titulos selecionados na tabela SFE, e chama os    ³±±
±±³          ³ Fontes reponsaveis por cada tipo de imposto para imprimir  ³±±
±±³          ³ a certificação de retenção                                 ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Grava SFE e Imprimi os Certificados de Retençao            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FGrvCrt(nTipOpe,aGerSfe)

Local clForn	:= ""
Local clLoja	:= ""
Local clImp		:= ""
Local clDescX5	:= ""
Local cMsgCert  := ""
Local cChvCert  := ""
Local cChvNota  := ""
Local cParcSE1	:=""
Local nX		:= 0
Local nCont		:= 0
Local nAliq		:= 0
Local nVlrIVA   := 0
Local nVlrRIR   := 0
Local nVlrRent	:= 0 
Local nPosNota	:= 0
Local lIVA		:= .F.
Local lRIR		:= .F.
Local llImpri	:= .F.
Local aGerSD1	:= {}
Local aGerRet	:= {} 
Local aImpRIR   := {}
Local aImpIVA   := {}
Local aVlrCP    := {}
Local alCertRet	:= {}  
lOCAL nI:= 1     
Local cNaturez:=""
Local cTipoTit:=""
Local lNumCert:=.F.
Local lNewCert:= SuperGetMV("MV_CERTUNI",.F.,.F.)
Private aCerts		:=	{}
Default aGerSfe := {}

If cPaisLoc$"EQU|VEN"         
 	If Len(aGerSfe)==0      
 		If Select("TMP1")>0
	 		aImpIVA:={}
	 		aImpRIR:={}	
	 		cChvNota:="" 		
	 		llImpri:=.T.
		 	DbSelectArea("TMP1")
			TMP1->(DbGoTop())              
			Do While TMP1->(!Eof())        
				If !Empty(TMP1->OK)                                     
					//1-Entrada|2-Saida
			 		If nTipOpe==1
						If cChvNota<>TMP1->D1_DOC+TMP1->D1_SERIE+TMP1->D1_CLIFOR+TMP1->D1_LOJA
					 		aImpIVA:={}
					 		aImpRIR:={}	         
	 						cChvNota:=TMP1->D1_DOC+TMP1->D1_SERIE+TMP1->D1_CLIFOR+TMP1->D1_LOJA
	 						If nTipImp == 1 
								If (TMP1->D1_VALIMP2+TMP1->D1_VALIMP3+TMP1->D1_VALIMP4)>0
									aImpIVA:=GerNumCert("IVA",1)
								Endif
							Endif	
							If nTipImp == 2 
					 			If TMP1->D1_VALIMP6>0
					 				aImpRIR:=GerNumCert("RIR",1)
			                    Endif
		                    Endif
		                    If nTipImp == 3 
				 				aImpRIR:=GerNumCert("RIR",1)
				 				aImpIVA:=aImpRIR
			                EndIf
						Endif	                
					Else
						If cChvNota<>TMP1->D2_DOC+TMP1->D2_SERIE+TMP1->D2_CLIFOR+TMP1->D2_LOJA
					 		aImpIVA:={}
					 		aImpRIR:={}	
							cChvNota:=TMP1->D2_DOC+TMP1->D2_SERIE+TMP1->D2_CLIFOR+TMP1->D2_LOJA
	 						If nTipImp == 1							
								If (TMP1->D2_VALIMP2+TMP1->D2_VALIMP3+TMP1->D2_VALIMP4)>0
									aImpIVA:=GerNumCert("IVA",2)
								Endif   
							Endif
	 						If nTipImp == 2 								
					 			If TMP1->D2_VALIMP6>0
					 				aImpRIR:=GerNumCert("RIR",2)
			                    Endif
			                Endif           
			                If nTipImp == 3
				 				aImpRIR:=GerNumCert("RIR",2)
				 				aImpIVA:=aImpRIR
			                EndIf
						Endif						
					Endif
					//1-Entrada|2-Saida
			 		If nTipOpe==1
				 		//SD1-IVA RETENCAO
						If Len(aImpIVA)>0
							//aImpRet[1]-Numero Certificado
							//aImpRet[1]-Numero Autorizacao           
					 		If TMP1->D1_VALIMP2>0                            
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],TMP1->D1_DOC,TMP1->D1_SERIE,TMP1->D1_CLIFOR,TMP1->D1_LOJA,"RV0",;
								TMP1->D1_CONCEPT,TMP1->D1_ALQIMP2,TMP1->D1_BASIMP2,TMP1->D1_VALIMP1,TMP1->D1_VALIMP2,TMP1->D1_ESPECIE,TMP1->D1_TES})
							Endif	
					 		If TMP1->D1_VALIMP3>0
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],TMP1->D1_DOC,TMP1->D1_SERIE,TMP1->D1_CLIFOR,TMP1->D1_LOJA,"RV1",;
								TMP1->D1_CONCEPT,TMP1->D1_ALQIMP3,TMP1->D1_BASIMP3,TMP1->D1_VALIMP1,TMP1->D1_VALIMP3,TMP1->D1_ESPECIE,TMP1->D1_TES})
							Endif	
					 		If TMP1->D1_VALIMP4>0
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],TMP1->D1_DOC,TMP1->D1_SERIE,TMP1->D1_CLIFOR,TMP1->D1_LOJA,"RV0",;
								TMP1->D1_CONCEPT,TMP1->D1_ALQIMP4,TMP1->D1_BASIMP4,TMP1->D1_VALIMP1,TMP1->D1_VALIMP4,TMP1->D1_ESPECIE,TMP1->D1_TES})
							Endif 
							//Entrada - Gera titulo Abatimento IR(temporario)
							nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6]+x[7] == TMP1->D1_DOC+TMP1->D1_SERIE+TMP1->D1_CLIFOR+TMP1->D1_LOJA+"I",TMP1->D1_ESPECIE})
							If nPosNota==0
								aAdd(aVlrCP,{TMP1->D1_DOC,TMP1->D1_SERIE,TMP1->D1_CLIFOR,TMP1->D1_LOJA,TMP1->D1_VALIMP2+TMP1->D1_VALIMP3+TMP1->D1_VALIMP4,"I",TMP1->D1_ESPECIE})
							Else
								aVlrCp[nPosNota][5]+=TMP1->D1_VALIMP2+TMP1->D1_VALIMP3+TMP1->D1_VALIMP4
							Endif
						Endif	                      
						//SD1-RIR RETENCAO
						If Len(aImpRIR)>0
					 		If TMP1->D1_VALIMP6>0
								//aImpRet[1]-Numero Certificado
								//aImpRet[1]-Numero Autorizacao
								aAdd(aGerRet,{aImpRIR[1],aImpRIR[2],TMP1->D1_DOC,TMP1->D1_SERIE,TMP1->D1_CLIFOR,TMP1->D1_LOJA,"RIR",;
								TMP1->D1_CONCEPT,TMP1->D1_ALQIMP6,TMP1->D1_BASIMP6,TMP1->D1_VALIMP6,TMP1->D1_VALIMP6,TMP1->D1_ESPECIE,TMP1->D1_TES})
	                        Endif
							//Entrada - Gera titulo Abatimento IR(temporario)
							nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6]+x[7] == TMP1->D1_DOC+TMP1->D1_SERIE+TMP1->D1_CLIFOR+TMP1->D1_LOJA+"R"+TMP1->D1_ESPECIE})
					   		If nPosNota==0
								aAdd(aVlrCP,{TMP1->D1_DOC,TMP1->D1_SERIE,TMP1->D1_CLIFOR,TMP1->D1_LOJA,TMP1->D1_VALIMP6,"R",TMP1->D1_ESPECIE})
							Else
								aVlrCp[nPosNota][5]+=TMP1->D1_VALIMP6
							Endif
				 		Endif
					Else    
		                nVlrRent:=0
				 		//SD2-IVA RETENCAO
						If Len(aImpIVA)>0
							//aImpRet[1]-Numero Certificado
							//aImpRet[1]-Numero Autorizacao
					 		If TMP1->D2_VALIMP2>0                            
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_CLIFOR,TMP1->D2_LOJA,"RV0",;
								TMP1->D2_CONCEPT,TMP1->D2_ALQIMP2,TMP1->D2_BASIMP2,TMP1->D2_VALIMP1,TMP1->D2_VALIMP2,TMP1->D2_ESPECIE,TMP1->D2_TES})
								nVlrRent+=TMP1->D2_VALIMP2
							Endif	
					 		If TMP1->D2_VALIMP3>0
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_CLIFOR,TMP1->D2_LOJA,"RV1",;
								TMP1->D2_CONCEPT,TMP1->D2_ALQIMP3,TMP1->D2_BASIMP3,TMP1->D2_VALIMP1,TMP1->D2_VALIMP3,TMP1->D2_ESPECIE,TMP1->D2_TES})
								nVlrRent+=TMP1->D2_VALIMP3
							Endif	
					 		If TMP1->D2_VALIMP4>0
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_CLIFOR,TMP1->D2_LOJA,"RV0",;
								TMP1->D2_CONCEPT,TMP1->D2_ALQIMP4,TMP1->D2_BASIMP4,TMP1->D2_VALIMP1,TMP1->D2_VALIMP4,TMP1->D2_ESPECIE,TMP1->D2_TES})
								nVlrRent+=TMP1->D2_VALIMP4
							Endif 
							cDescHist:=aImpIVA[1]
							//Saida - Gera titulo Abatimento IVA
							If (TMP1->D2_VALIMP2+TMP1->D2_VALIMP3+TMP1->D2_VALIMP4)>0
								nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6]+x[7] == TMP1->D2_DOC+TMP1->D2_SERIE+TMP1->D2_CLIFOR+TMP1->D2_LOJA+"I"+TMP1->D2_ESPECIE})
								If nPosNota==0
									aAdd(aVlrCP,{TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_CLIFOR,TMP1->D2_LOJA,TMP1->D2_VALIMP2+TMP1->D2_VALIMP3+TMP1->D2_VALIMP4,"I",TMP1->D2_ESPECIE})
								Else
									aVlrCp[nPosNota][5]+=(TMP1->D2_VALIMP2+TMP1->D2_VALIMP3+TMP1->D2_VALIMP4)
								Endif
						   	Endif
						Endif	
						//SD2-RIR RETENCAO        
						If Len(aImpRIR)>0
				 			If TMP1->D2_VALIMP6>0
								//aImpRet[1]-Numero Certificado
								//aImpRet[1]-Numero Autorizacao
								aAdd(aGerRet,{aImpRIR[1],aImpRIR[2],TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_CLIFOR,TMP1->D2_LOJA,"RIR",;
								TMP1->D2_CONCEPT,TMP1->D2_ALQIMP6,TMP1->D2_BASIMP6,TMP1->D2_VALIMP1,TMP1->D2_VALIMP6,TMP1->D2_ESPECIE,TMP1->D2_TES})
								nVlrRent+=TMP1->D2_VALIMP6
								cDescHist:=aImpRIR[1]
								
								//Saida - Gera titulo Abatimento IR
								nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6]+x[2] == TMP1->D2_DOC+TMP1->D2_SERIE+TMP1->D2_CLIFOR+TMP1->D2_LOJA+"R"+TMP1->D2_ESPECIE})
								If nPosNota==0
									aAdd(aVlrCP,{TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_CLIFOR,TMP1->D2_LOJA,TMP1->D2_VALIMP6,"R",TMP1->D2_ESPECIE})
								Else
									aVlrCp[nPosNota][5]+=TMP1->D2_VALIMP6
								Endif
		                    Endif
			 			Endif
			        Endif	    
			    Endif    
       			TMP1->(DbSkip())
		    End
		 Endif
	Else     
		//Documento de Entrada
		//aGerSfe[01][01]- .T.-Inclusao|.F.-Exclusao
		//aGerSfe[01][02]- Codigo do Fornecedor
		//aGerSfe[01][03]- Loja
		//aGerSfe[01][04]- Numero da fatura
		//aGerSfe[01][05]- Serie
		//aGerSfe[01][06]- Valor Imposto IVA
		//aGerSfe[01][07]- Valor Imposto IR
		aGerRet:={}		                              
		If aGerSfe[1][1]
			DbSelectArea("SFE")                                               
			SFE->(DbSetOrder(4))//FE_FILIAL+FE_FORNECE+FE_LOJA+FE_NFISCAL+FE_SERIE
			If SFE->(DbSeek(xFilial("SFE")+Avkey(aGerSfe[nCont][2],"FE_FORNECE")+Avkey(aGerSfe[nCont][3],"FE_LOJA")+;
				Avkey(aGerSfe[nCont][4],"FE_NFISCAL")+Avkey(aGerSfe[nCont][5],"FE_SERIE")))
				Do While SFE->(!Eof()) .And. SFE->FE_FORNECE==aGerSfe[nCont][2] .And. SFE->FE_LOJA==aGerSfe[nCont][3] ;
				.And. SFE->FE_NFISCAL==aGerSfe[nCont][4] .And. SFE->FE_SERIE==aGerSfe[nCont][5] 
					RecLock("SFE",.F.) 
					Dbdelete()
					SFE->(MsUnLock())
					SFE->(DbSkip())
				End
			Endif
		Else                      
			If SuperGetMv("MV_IMPCP",.F.,.F.)
				llImpri:=.T.
			Endif
			lIVA   :=.F.
			lRIR   :=.F.
			aGerSD1:={}
			aImpIVA:={}
			aImpRIR:={}			
			If cPaisLoc<>"VEN" .Or. cPaisLoc=="VEN" .and. nTipOpe==1 
				DbSelectArea("SD1")
				SD1->(DbSetOrder(1))//D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
				SD1->(DbGoTop())
				If DbSeek(xFilial("SD1")+AvKey(aGerSfe[1][4],"D1_DOC")+AvKey(aGerSfe[1][5],"D1_SERIE")+AvKey(aGerSfe[1][2],"D1_FORNECE")+AvKey(aGerSfe[1][3],"D1_LOJA"))
					lNumCert:=.F.
					Do While SD1->(!Eof()) .And. Alltrim(SD1->D1_DOC)==Alltrim(aGerSfe[1][4]) .And. Alltrim(SD1->D1_SERIE)==Alltrim(aGerSfe[1][5]) ;
					.And. Alltrim(SD1->D1_FORNECE)==Alltrim(aGerSfe[1][2]) .And. Alltrim(SD1->D1_LOJA)==Alltrim(aGerSfe[1][3])
						nPosImp:=0
						//IVA RETENCAO
						If SD1->D1_VALIMP2>0
							lIVA:=.T.
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ESPECIE+SD1->D1_TES+SD1->D1_CONCEPT+"RV0"})
							If nPosImp==0
								aAdd(aGerSD1,{SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ESPECIE,SD1->D1_TES,SD1->D1_CONCEPT,"RV0",;
								SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_ESPECIE,SD1->D1_BASIMP1,SD1->D1_ALQIMP2,SD1->D1_VALIMP2,SD1->D1_VALIMP1,SD1->D1_TES})
							Else
								aGerSD1[nPosImp][10]+=SD1->D1_BASIMP2
								aGerSD1[nPosImp][12]+=SD1->D1_VALIMP2
								aGerSD1[nPosImp][13]+=SD1->D1_VALIMP1
							Endif	
						Endif
						If SD1->D1_VALIMP3>0
							lIVA:=.T.					
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ESPECIE+SD1->D1_TES+SD1->D1_CONCEPT+"RV1"})
							If nPosImp==0
								aAdd(aGerSD1,{SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ESPECIE,SD1->D1_TES,SD1->D1_CONCEPT,"RV1",;
								SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_ESPECIE,SD1->D1_BASIMP3,SD1->D1_ALQIMP3,SD1->D1_VALIMP3,SD1->D1_VALIMP1,SD1->D1_TES})
							Else
								aGerSD1[nPosImp][10]+=SD1->D1_BASIMP3
								aGerSD1[nPosImp][12]+=SD1->D1_VALIMP3
								aGerSD1[nPosImp][13]+=SD1->D1_VALIMP1
							Endif	
						Endif
						If SD1->D1_VALIMP4>0
							lIVA:=.T.					
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ESPECIE+SD1->D1_TES+SD1->D1_CONCEPT+"RV2"})
							If nPosImp==0
								aAdd(aGerSD1,{SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ESPECIE,SD1->D1_TES,SD1->D1_CONCEPT,"RV2",;
								SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_ESPECIE,SD1->D1_BASIMP4,SD1->D1_ALQIMP4,SD1->D1_VALIMP4,SD1->D1_VALIMP1,SD1->D1_TES})
							Else
								aGerSD1[nPosImp][10]+=SD1->D1_BASIMP4
								aGerSD1[nPosImp][12]+=SD1->D1_VALIMP4
								aGerSD1[nPosImp][13]+=SD1->D1_VALIMP1
							Endif	
						Endif               
						If (SD1->D1_VALIMP2+SD1->D1_VALIMP3+SD1->D1_VALIMP4)>0 
							//Entrada - Gera titulo Abatimento IR(temporario)
							nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6]+x[7] == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+"I"+SD1->D1_ESPECIE})
							If nPosNota==0
								aAdd(aVlrCP,{SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_VALIMP2+SD1->D1_VALIMP3+SD1->D1_VALIMP4,"I",SD1->D1_ESPECIE})
							Else
								aVlrCp[nPosNota][5]+=SD1->D1_VALIMP2+SD1->D1_VALIMP3+SD1->D1_VALIMP4
							Endif
						Endif
						//RIR RETENCAO
						If SD1->D1_VALIMP6>0
							lRIR:=.T.					
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ESPECIE+SD1->D1_TES+SD1->D1_CONCEPT+"RIR"})
							If nPosImp==0
							If cPaisLoc == "VEN"
								dbSelectArea("SFF")
								SFF->(DBSetOrder(14))
								If SFF->(DBSeek(xFilial("SFF") + SFB->FB_CODIGO + SA2->A2_GRTRIB + SB1->B1_GRTRIB))
									aAdd(aGerSD1,{SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ESPECIE,SD1->D1_TES,SFF->FF_CONCEPT,"RIR",;
									SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_ESPECIE,SD1->D1_BASIMP6,SFF->FF_ALIQ,SD1->D1_VALIMP6,SD1->D1_VALIMP6,SD1->D1_TES})
								EndIf
							Else
								DbSelectArea("CCR") 
								CCR->(DbSetOrder(1))
								CCR->(DbGoTop())
								If DbSeek(xFilial("CCR")+AvKey(SD1->D1_CONCEPT,"CCR_CONCEP"))
									aAdd(aGerSD1,{SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ESPECIE,SD1->D1_TES,SD1->D1_CONCEPT,"RIR",;
										SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_ESPECIE,SD1->D1_BASIMP6,CCR->CCR_ALIQ,SD1->D1_VALIMP6,SD1->D1_VALIMP6,SD1->D1_TES})
								Endif
								Endif
							Else
								aGerSD1[nPosImp][10]+=SD1->D1_BASIMP6
								aGerSD1[nPosImp][12]+=SD1->D1_VALIMP6
								aGerSD1[nPosImp][13]+=SD1->D1_VALIMP6
							Endif	
							If SD1->D1_VALIMP6>0
								//Entrada - Gera titulo Abatimento IR(temporario)
								nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6] +x[7]== SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+"R"+SD1->D1_ESPECIE})
								If nPosNota==0
									aAdd(aVlrCP,{SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_VALIMP6,"R",SD1->D1_ESPECIE})
								Else
									aVlrCp[nPosNota][5]+=SD1->D1_VALIMP6
								Endif
							Endif
						Endif
						SD1->(DbSkip())                                   
					End
					If (cPaisLoc == "EQU" .And. !lNumCert .And. lNewCert) .And. (lIVA .Or. lRIR)
						If lIVA
							aImpIVA:=GerNumCert("CER",1)
							aImpRIR:=aImpIVA
							If Len(aImpIVA)==0
								lIVA:=.F.
								lRIR:=.F. 
							Else
								lNumCert:=.T.	
							Endif
						ElseIf lRIR
							aImpRIR:=GerNumCert("CER",1)
							aImpIVA:=aImpRIR
							If Len(aImpRIR)==0
								lRIR:=.F.
								lIVA:=.F.
							Else
								lNumCert:=.T.	
							Endif
						EndIf
					Else
						If lIVA  .And. !lNumCert
							aImpIVA:=GerNumCert("IVA",1)
							aImpRIR:=aImpIVA
							If Len(aImpIVA)==0
								lIVA:=.F.
								lRIR:=.F. 
							Else
								lNumCert:=.T.	
							Endif					
						Endif
						If lRIR  .And. !lNumCert
							aImpRIR:=GerNumCert("RIR",1)
							aImpIVA:=aImpRIR
							If Len(aImpRIR)==0
								lRIR:=.F.
								lIVA:=.F.
							Else
								lNumCert:=.T.	
							Endif
						Endif 
					EndIf
					If lIVA .Or. lRIR	
						For nCont:=1 To Len(aGerSD1)
							If Alltrim(aGerSD1[nCont][6])=="RIR"   
								aAdd(aGerRet,{aImpRIR[1],aImpRIR[2],aGerSD1[nCont][1],aGerSD1[nCont][2],aGerSD1[nCont][7],aGerSD1[nCont][8],aGerSD1[nCont][6],;
								aGerSD1[nCont][5],aGerSD1[nCont][11],aGerSD1[nCont][10],aGerSD1[nCont][13],aGerSD1[nCont][12],aGerSD1[nCont][3],aGerSD1[nCont][14]})
							Else
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],aGerSD1[nCont][1],aGerSD1[nCont][2],aGerSD1[nCont][7],aGerSD1[nCont][8],aGerSD1[nCont][6],;
								aGerSD1[nCont][5],aGerSD1[nCont][11],aGerSD1[nCont][10],aGerSD1[nCont][13],aGerSD1[nCont][12],aGerSD1[nCont][3],aGerSD1[nCont][14]})
							Endif       
						Next		
	    	        Endif
				Endif	
			
			ElseIf  cPaisLoc=="VEN" .and. nTipOpe==2
				DbSelectArea("SD2")
				SD2->(DbSetOrder(3))//D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
				SD2->(DbGoTop())
				If DbSeek(xFilial("SD2")+AvKey(aGerSfe[1][4],"D2_DOC")+AvKey(aGerSfe[1][5],"D2_SERIE")+AvKey(aGerSfe[1][2],"D2_CLIENTE")+AvKey(aGerSfe[1][3],"D2_LOJA"))
					lNumCert:=.F.
					Do While SD2->(!Eof()) .And. Alltrim(SD2->D2_DOC)==Alltrim(aGerSfe[1][4]) .And. Alltrim(SD2->D2_SERIE)==Alltrim(aGerSfe[1][5]) ;
					.And. Alltrim(SD2->D2_CLIENTE)==Alltrim(aGerSfe[1][2]) .And. Alltrim(SD2->D2_LOJA)==Alltrim(aGerSfe[1][3])
						nPosImp:=0
						//IVA RETENCAO
						If SD2->D2_VALIMP2>0
							lIVA:=.T.
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_ESPECIE+SD2->D2_TES+""+"RV0"})
							If nPosImp==0
								aAdd(aGerSD1,{SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_ESPECIE,SD2->D2_TES,"","RV0",;
								SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_ESPECIE,SD2->D2_BASIMP1,SD2->D2_ALQIMP2,SD2->D2_VALIMP2,SD2->D2_VALIMP2,SD2->D2_TES})
							Else
								aGerSD1[nPosImp][10]+=SD2->D2_BASIMP2
								aGerSD1[nPosImp][12]+=SD2->D2_VALIMP2
								aGerSD1[nPosImp][13]+=SD2->D2_VALIMP1
							Endif	
						Endif
						If SD2->D2_VALIMP3>0
							lIVA:=.T.					
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_ESPECIE+SD2->D2_TES+""+"RV1"})
							If nPosImp==0
								aAdd(aGerSD1,{SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_ESPECIE,SD2->D2_TES,"","RV1",;
								SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_ESPECIE,SD2->D2_BASIMP1,SD2->D2_ALQIMP2,SD2->D2_VALIMP2,SD2->D2_VALIMP2,SD2->D2_TES})
							Else
								aGerSD1[nPosImp][10]+=SD2->D2_BASIMP3
								aGerSD1[nPosImp][12]+=SD2->D2_VALIMP3
								aGerSD1[nPosImp][13]+=SD2->D2_VALIMP1
							Endif	
						Endif
						If SD2->D2_VALIMP4>0
							lIVA:=.T.					
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_ESPECIE+SD2->D2_TES+""+"RV2"})
							If nPosImp==0
								aAdd(aGerSD1,{SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_ESPECIE,SD2->D2_TES,"","RV2",;
								SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_ESPECIE,SD2->D2_BASIMP1,SD2->D2_ALQIMP2,SD2->D2_VALIMP2,SD2->D2_VALIMP2,SD2->D2_TES})
							Else
								aGerSD1[nPosImp][10]+=SD2->D2_BASIMP4
								aGerSD1[nPosImp][12]+=SD2->D2_VALIMP4
								aGerSD1[nPosImp][13]+=SD2->D2_VALIMP1
							Endif	
						Endif               
						If (SD2->D2_VALIMP2+SD2->D2_VALIMP3+SD2->D2_VALIMP4)>0 
							//Entrada - Gera titulo Abatimento IR(temporario)
							nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6]+x[7] == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+"I"+SD2->D2_ESPECIE})
							If nPosNota==0
								aAdd(aVlrCP,{SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_VALIMP2+SD2->D2_VALIMP3+SD2->D2_VALIMP4,"I",SD2->D2_ESPECIE})
							Else
								aVlrCp[nPosNota][5]+=SD2->D2_VALIMP2+SD2->D2_VALIMP3+SD2->D2_VALIMP4
							Endif
						Endif
						//RIR RETENCAO
						If SD2->D2_VALIMP6>0
							lRIR:=.T.					
							nPosImp:=aScan(aGerSD1,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_ESPECIE+SD2->D2_TES+""+"RIR"})
							If nPosImp==0
								dbSelectArea("SFF")
								SFF->(DBSetOrder(14))
								If SFF->(DBSeek(xFilial("SFF") + SFB->FB_CODIGO + SA2->A2_GRTRIB + SB1->B1_GRTRIB))
									aAdd(aGerSD1,{SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_ESPECIE,SD2->D2_TES,"","RIR",;
									SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_ESPECIE,SD2->D2_BASIMP6,SFF->FF_ALIQ,SD2->D2_VALIMP6,SD2->D2_VALIMP6,SD2->D2_TES})
								EndIf
							Else
								aGerSD1[nPosImp][10]+=SD2->D2_BASIMP6
								aGerSD1[nPosImp][12]+=SD2->D2_VALIMP6
								aGerSD1[nPosImp][13]+=SD2->D2_VALIMP6
							Endif	
							If SD2->D2_VALIMP6>0
								//Entrada - Gera titulo Abatimento IR(temporario)
								nPosNota:= aScan(aVlrCP,{|x| x[1]+x[2]+x[3]+x[4]+x[6] +x[7]== SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+"R"+SD2->D2_ESPECIE})
								If nPosNota==0
									aAdd(aVlrCP,{SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_VALIMP6,"R",SD2->D2_ESPECIE})
								Else
									aVlrCp[nPosNota][5]+=SD2->D2_VALIMP6
								Endif
							Endif
						Endif
						SD2->(DbSkip())                                   
					End
					If lIVA  .And. !lNumCert
						aImpIVA:=GerNumCert("IVA",2)
						aImpRIR:=aImpIVA
						If Len(aImpIVA)==0
							lIVA:=.F.
							lRIR:=.F. 
						Else
							lNumCert:=.T.	
						Endif					
					Endif
					If lRIR  .And. !lNumCert
						aImpRIR:=GerNumCert("RIR",2)
						aImpIVA:=aImpRIR
						If Len(aImpRIR)==0
							lRIR:=.F.
							lIVA:=.F.
						Else
							lNumCert:=.T.	
						Endif
					Endif 
					If lIVA .Or. lRIR	
						For nCont:=1 To Len(aGerSD1)
							If Alltrim(aGerSD1[nCont][6])=="RIR"   
								aAdd(aGerRet,{aImpRIR[1],aImpRIR[2],aGerSD1[nCont][1],aGerSD1[nCont][2],aGerSD1[nCont][7],aGerSD1[nCont][8],aGerSD1[nCont][6],;
								aGerSD1[nCont][5],aGerSD1[nCont][11],aGerSD1[nCont][10],aGerSD1[nCont][13],aGerSD1[nCont][12],aGerSD1[nCont][3],aGerSD1[nCont][14]})
							Else
								aAdd(aGerRet,{aImpIVA[1],aImpIVA[2],aGerSD1[nCont][1],aGerSD1[nCont][2],aGerSD1[nCont][7],aGerSD1[nCont][8],aGerSD1[nCont][6],;
								aGerSD1[nCont][5],aGerSD1[nCont][11],aGerSD1[nCont][10],aGerSD1[nCont][13],aGerSD1[nCont][12],aGerSD1[nCont][3],aGerSD1[nCont][14]})
							Endif       
						Next		
	    	        Endif
				Endif     
			EndIf			
		Endif	
	Endif  
 	If Len(aGerRet)>0      
		cMsgCert:=""
		cChvCert:=""
		alCertRet:={}                                   
		For nCont:=1 To Len(aGerRet)
			Begin Transaction
			DbSelectArea("SFE")
			RecLock("SFE",.T.)
			SFE->FE_FILIAL	:= xFilial("SFE")									//Filial que está gerando o certificado
			SFE->FE_NROCERT	:= aGerRet[nCont][1]								//Numero Certificado
			If cPaisLoc<>"VEN"
				SFE->FE_NUMAUT	:= aGerRet[nCont][2]								//Numero Autorizacao
				SFE->FE_TES		:= aGerRet[nCont][14]								//tes da Nota			
			EndIf
			SFE->FE_EMISSAO	:= dDataBase										//Data Emissao
			SFE->FE_NFISCAL	:= aGerRet[nCont][3]								//Numero da fatura
			SFE->FE_SERIE	:= aGerRet[nCont][4]								//Serie da fatura
			If nTipOpe==1 .Or. nTipOpe==2 .And. cPaisLoc=="VEN"
				SFE->FE_FORNECE	:= aGerRet[nCont][5]							//Codigo do Fornecedor
				SFE->FE_LOJA   	:= aGerRet[nCont][6]							//Loja			
			Else
				SFE->FE_CLIENTE	:= aGerRet[nCont][5]							//Codigo do Cliente
				SFE->FE_LOJCLI 	:= aGerRet[nCont][6]							//Loja			
			Endif
			SFE->FE_TIPO	:= Iif(aGerRet[nCont][7]=="RIR","R","I")			//Tipo de Imposto
			SFE->FE_CONCEPT := aGerRet[nCont][8]								//Codigo Fiscal da Operação	
			SFE->FE_ALIQ	:= aGerRet[nCont][9]								//Aliquota para o Calculo
			SFE->FE_VALBASE	:= aGerRet[nCont][10]								//Base de calculo da retenção
			SFE->FE_VALIMP	:= aGerRet[nCont][11]								//Valor do imposto da retenção
			SFE->FE_RETENC	:= aGerRet[nCont][12]								//Valor da retenção
			SFE->FE_ESPECIE	:= aGerRet[nCont][13]								//Especie da Nota
            
			If SFE->(FieldPos("FE_CODRET")) > 0
				DbSelectArea("SFB") 
				SFB->(DbSetOrder(1))                                
				If SFB->(DbSeek(xFilial("SFB")+AvKey(aGerRet[nCont][7],"FB_CODIGO"))) 
					SFE->FE_CODRET	:= SFB->FB_CODRET
				Endif					
			EndIf
			SFE->(MsUnLock())
			End  Transaction					
			If cPaisLoc=="VEN"
				nX:=aScan(alCertRet,{|x| Alltrim(x[1])+Alltrim(x[5])+Alltrim(Str(x[9])) == Alltrim(SFE->FE_NROCERT)+Alltrim(SFE->FE_TIPO)+Alltrim(Str(SFE->FE_ALIQ))})
			Else
				nX:=aScan(alCertRet,{|x| Alltrim(x[1])+Alltrim(x[5])+Alltrim(Str(x[9]))+Alltrim(x[14])+Alltrim(x[15]) == Alltrim(SFE->FE_NROCERT)+Alltrim(SFE->FE_TIPO)+Alltrim(Str(SFE->FE_ALIQ))+Alltrim(SFE->FE_CODRET)+Alltrim(SFE->FE_NUMAUT)})
			EndIf
			If nX==0
				aadd(alCertRet,{SFE->FE_NROCERT,;	// [1]	Numero Certificado
					SFE->FE_EMISSAO,;	// [2]	Data Emissao
					Iif(cPaisLoc=="EQU",Iif(!Empty(SFE->FE_CLIENTE),SFE->FE_CLIENTE,SFE->FE_FORNECE),SFE->FE_FORNECE),;	// [3]	Codigo do Fornecedor
					Iif(cPaisLoc=="EQU",Iif(!Empty(SFE->FE_CLIENTE),SFE->FE_LOJCLI,SFE->FE_LOJA)    ,SFE->FE_LOJA),;    // [4]	Loja
					SFE->FE_TIPO,;		// [5]	Tipo
					SFE->FE_NFISCAL,;	// [6]	Numero da fatura
					SFE->FE_SERIE,;		// [7]	Serie da fatura
					SFE->FE_VALBASE,;	// [8]	Base de calculo da retenção
					SFE->FE_ALIQ,;		// [9]	Aliquota para o Calculo
					SFE->FE_FILIAL,;	// [10]	Filial que está gerando o certificado
					SFE->FE_VALIMP,;	// [11]	Valor do imposto da retenção
					SFE->FE_RETENC,;	// [12]	Valor da retenção 
					SFE->FE_CONCEPT,;	// [13]	Codigo Fiscal da Operação
					Iif (SFE->(FieldPos("FE_CODRET")) > 0,SFE->FE_CODRET,""),;	// [14]	Codigo Retencao
					Iif (SFE->(FieldPos("FE_NUMAUT")) > 0,SFE->FE_NUMAUT,""),;	// [15]	Numero Autorizacao
					Iif(cPaisLoc=="EQU",SFE->FE_ESPECIE,""),; // [16] Espécie da nota
					Iif(cPaisLoc=="EQU",Iif(!Empty(SFE->FE_CLIENTE),"C","F"),"")}) // [17] Tipo (C-Cliente\F-Fornecedor)
		    Else
		   		alCertRet[nX][08]+=SFE->FE_VALBASE
				alCertRet[nX][11]+=SFE->FE_VALIMP
				alCertRet[nX][12]+=SFE->FE_RETENC
		    Endif
			
			If cChvCert<>Alltrim(aGerRet[nCont][3])+Alltrim(aGerRet[nCont][4])+Alltrim(aGerRet[nCont][5])+Alltrim(aGerRet[nCont][6])
				cMsgCert+=STR0001+":"+Alltrim(aGerRet[nCont][3])+'-'+Alltrim(aGerRet[nCont][4])+Chr(13)+Chr(10)
				cMsgCert+="***"+STR0043+Space(1)+Alltrim(aGerRet[nCont][1])+"***"+Chr(13)+Chr(10)//Gerado o Numero de Certificado
				cChvCert:=Alltrim(aGerRet[nCont][3])+Alltrim(aGerRet[nCont][4])+Alltrim(aGerRet[nCont][5])+Alltrim(aGerRet[nCont][6])
			Endif
		Next
		For nCont:=1 To Len(aVlrCP)
			cParcSe1:=""
			If ((nTipOpe==1 .And. Alltrim(aVlrCp[nCont][7]) <> "NDE") .or.  Alltrim(aVlrCp[nCont][7]) == "NDI") .And. !("NC" $ aVlrCp[nCont][7])
				cPrefixo	:= 	Iif (Empty (aVlrCp[nCont][2]), &(SuperGetMV ("MV_2DUPREF")), aVlrCp[nCont][2])
				aArea:=GetArea()
				DbSelectArea("SE2")
				DbSetOrder(6)     
				aTitulo:={}
				If SE2->(dbSeek(xFilial("SE2")+aVlrCp[nCont][3]+aVlrCp[nCont][4]+cPrefixo+aVlrCp[nCont][1]) )
					
					WHile SE2->(!Eof()) .And. xFilial("SE2")+aVlrCp[nCont][3]+aVlrCp[nCont][4]+cPrefixo+aVlrCp[nCont][1] ==  ;
				                     SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM
				        If !(SE2->E2_TIPO$ MVIVABT) .And. !(SE2->E2_TIPO$ MVIRABT)
					       AADD(aTitulo,SE2->E2_PARCELA)              
					       cNaturez:=SE2->E2_NATUREZ           
						   cTipoTit:= SE2->E2_TIPO
					   	EndIf
					    SE2->(DbSkip())
					EndDo 
				EndIf			
				//Entrada-Gera Titulo de Abatimento          
				nValor	:= 0
				nValorT	:= 0 
				RestArea(aArea)
				nI:=1
				lUnica:=.T.
				DbSelectArea("SED")
				DbSetOrder(1)     
				If (dbSeek(xFilial("SED")+cNaturez))
					lUnica:=IIf(SED->ED_RATRET =="1",.T.,.F.)
				EndIf
				RestArea(aArea)
				If lUnica
					fGerAbatCP(aVlrCp[nCont][2], aVlrCp[nCont][1],aTitulo[1],cTipoTit, aVlrCp[nCont][3], aVlrCp[nCont][4],aVlrCp[nCont][5] ,aVlrCp[nCont][6])  
				Else
					For nI:=1 to Len(aTitulo)
						nValor:= Round((aVlrCp[nCont][5]/Len(aTitulo)),GetMV("MV_CENT"))
						
						If nI==Len(aTitulo)
							nValor:= aVlrCp[nCont][5] -  nValorT
						Else
							nValorT:=nValorT + nValor
						EndIf
						fGerAbatCP(aVlrCp[nCont][2], aVlrCp[nCont][1],aTitulo[nI],cTipoTit, aVlrCp[nCont][3], aVlrCp[nCont][4], nValor ,aVlrCp[nCont][6])  
					Next
				EndIf	
			ElseIF  !("NC" $ aVlrCp[nCont][7])   
					//Saida-Gera Titulo de Abatimento          
				cPrefixo	:= 	Iif (Empty (aVlrCp[nCont][2]), &(SuperGetMV ("MV_1DUPREF")), aVlrCp[nCont][2])
				aArea:=GetArea()
				DbSelectArea("SE1")
				DbSetOrder(2)     
				aTitulo:={}
				If SE1->(dbSeek(xFilial("SE1")+aVlrCp[nCont][3]+aVlrCp[nCont][4]+cPrefixo+aVlrCp[nCont][1]) )
					
					WHile SE1->(!Eof()) .And. xFilial("SE1")+aVlrCp[nCont][3]+aVlrCp[nCont][4]+cPrefixo+aVlrCp[nCont][1] ==  ;
					                     SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM
					    If !(SE1->E1_TIPO$ MVIVABT) .And. !(SE1->E1_TIPO$ MVIRABT)
					       	AADD(aTitulo,SE1->E1_PARCELA)              
						   	cNaturez:=SE1->E1_NATUREZ
							cTipoTit:= SE1->E1_TIPO
					   	EndIf
					    SE1->(DbSkip())
					EndDo 
				EndIf
				//Entrada-Gera Titulo de Abatimento          
				nValor	:= 0
				nValorT	:= 0 
				nI:=1
				lUnica:=.T.
				DbSelectArea("SED")
				DbSetOrder(1)     
				If (dbSeek(xFilial("SED")+cNaturez))
					lUnica:=IIf(SED->ED_RATRET =="1",.T.,.F.)
				EndIf
				RestArea(aArea)
				If lUnica
					fGerAbatCR(aVlrCp[nCont][2], aVlrCp[nCont][1],aTitulo[1], cTipoTit, aVlrCp[nCont][3], aVlrCp[nCont][4],aVlrCp[nCont][5],aVlrCp[nCont][6])  
				Else
					For nI:=1 to Len(aTitulo)
						nValor:= Round((aVlrCp[nCont][5]/Len(aTitulo)),GetMV("MV_CENT"))
						If nI==Len(aTitulo)
							nValor:= aVlrCp[nCont][5] -  nValorT     
						Else
						nValorT:=nValorT + nValor	
						EndIf
						fGerAbatCR(aVlrCp[nCont][2], aVlrCp[nCont][1],aTitulo[nI],cTipoTit, aVlrCp[nCont][3], aVlrCp[nCont][4], nValor,aVlrCp[nCont][6])  
				    Next
				EndIf    
			Endif
		Next	                                                        
    Endif     
	If llImpri
		If Len(alCertRet)>0
			FISR014(alCertRet) 
		Endif
	ElseIf !Empty(cMsgCert) 
		Aviso(STR0011,cMsgCert,{STR0021})	// "Certificados de Retenção"###
	Endif

Else   // OUTROS PAISES

	dbSelectArea("TMP1")
	TMP1->(dbGoTop())
	WHILE TMP1->(!EOF())
		If !Empty(TMP1->OK)
			If Alltrim(clForn)+Alltrim(clLoja) <> Alltrim(TMP1->F1_FORNECE)+Alltrim(TMP1->F1_LOJA)
				clForn	:= TMP1->F1_FORNECE
				clLoja	:= TMP1->F1_LOJA

				If MV_PAR01 == 1 		// IVA
					clImp	:= "RV0"
				ElseIf MV_PAR01 == 2 	// ICA
					clImp	:= "RC0"
				Else 					//Fonte
					clImp	:= "RF0"
				EndIf

				dbSelectArea("SX5")
				If dbSeek(xFilial("SX5")+"99"+clImp)
					#ifdef SPANISH
						clDescX5 := (X5Descri())
					#else
						#ifdef ENGLISH
							clDescX5 := (X5Descri())
						#else
							clDescX5 := (X5Descri())
						#endif
					#endif

					clDescX5 := Alltrim(StrZero(VAL(clDescX5)+1,TamSx3("FE_NROCERT")[1]))

					If RecLock("SX5",.F.)
						Replace X5_DESCRI	WITH clDescX5
						Replace X5_DESCSPA	WITH clDescX5
						Replace X5_DESCENG	WITH clDescX5
						MsUnLock()
					EndIf
				EndIf
			EndIf

			dbSelectArea("SFE")
			RecLock("SFE",.T.)
			SFE->FE_EMISSAO	:= dDataBase
			SFE->FE_FORNECE	:= TMP1->F1_FORNECE
			SFE->FE_LOJA	:= TMP1->F1_LOJA
			SFE->FE_NFISCAL	:= TMP1->F1_DOC
			SFE->FE_SERIE	:= TMP1->F1_SERIE
			SFE->FE_FILIAL	:= xFilial("SFE")
			SFE->FE_NROCERT := clDescX5
			SFE->FE_CONCEPT	:= TMP1->F4_TIPORET
			If MV_PAR01 == 1 		// IVA
				SFE->FE_TIPO	:= "I"
				SFE->FE_VALBASE	:= TMP1->F1_BASIMP1
				SFE->FE_VALIMP	:= TMP1->F1_VALIMP1  //IVA operacion
				SFE->FE_RETENC	:= TMP1->F1_VALIMP2
				SFE->FE_ALIQ	:= TMP1->F3_ALQIMP2
			ElseIf MV_PAR01 == 2 	// ICA
				SFE->FE_TIPO	:= "C"
				SFE->FE_VALBASE	:= TMP1->F1_BASIMP7
				SFE->FE_VALIMP	:= TMP1->F1_VALIMP7
				SFE->FE_RETENC	:= TMP1->F1_VALIMP7
				SFE->FE_ALIQ	:= TMP1->F3_ALQIMP7
			Else 					// Fonte
			    SFE->FE_TIPO	:= "F"
			    SFE->FE_VALBASE	:= TMP1->F1_BASIMP4
			    SFE->FE_VALIMP	:= TMP1->F1_VALIMP4
				SFE->FE_RETENC	:= TMP1->F1_VALIMP4
				SFE->FE_ALIQ	:= TMP1->F3_ALQIMP4
			EndIf
			Iif(cPaisLoc=="COL",FE_CFO:= TMP1->F3_CFO,)
			Iif(cPaisLoc=="COL",FE_ESPECIE:= TMP1->F3_ESPECIE,)
			
			SFE->(MsUnLock())
			
			llImpri := .T.
			

				aadd(alCertRet,{SFE->FE_NROCERT,;	// [1]	Numero Certificado
								SFE->FE_EMISSAO,;	// [2]	Data Emissao
								SFE->FE_FORNECE,;	// [3]	Codigo do Fornecedor
								SFE->FE_LOJA,;		// [4]	Loja
								SFE->FE_TIPO,;		// [5]	Tipo
								SFE->FE_NFISCAL,;	// [6]	Numero da fatura
								SFE->FE_SERIE,;		// [7]	Serie da fatura
								SFE->FE_VALBASE,;	// [8]	Base de calculo da retenção
								SFE->FE_ALIQ,;		// [9]	Aliquota para o Calculo
								SFE->FE_FILIAL,;	// [10]	Filial que está gerando o certificado
								SFE->FE_VALIMP,;	// [11]	Valor do imposto da retenção
								SFE->FE_RETENC,;	// [12]	Valor da retenção
								SFE->FE_CONCEPT,;   // [13]	Codigo Fiscal da Operação
								Iif(cPaisLoc=="COL",TMP1->F3_CFO,""),; // [14] Colombia Codigo Fiscal
								Iif(cPaisLoc=="COL",TMP1->F_TIPO,""),;  // [15] Equador-Codigo Retencao / Colombia Tipo docto 1= entrada 2 = Salida
								Iif(cPaisLoc=="COL",TMP1->F3_ESPECIE,"")}) // [16] Espécie da nota
									
		EndIf
		TMP1->(dbSkip())
	EndDo 
	              
	If llImpri
		If cPaisLoc=="COL"
			alCertRet := FIS015GR(alCertRet)
		EndIf
	
		If nTipImp == 1 		// IVA
			MATR991(alCertRet)
		ElseIf nTipImp == 2 	// ICA
			MATR993(alCertRet)
		Else 					//Fonte
		    MATR992(alCertRet)
		EndIf
	Endif
Endif	
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GerNumCert³ Autor ³ Marcos Kato          ³ Data ³30/07/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o proximo numero do certificado do imposto        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Retorna o numero de certificado e o Numero de Autorizacao  ³±±
±±³          ³ aArray[1] -> Numero Certificado                            ³±±
±±³          ³ aArray[2] -> Numero Autorizacao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Equador                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GerNumCert(cImp,nTipo)
Local lCertOK	:=.F.
Local cImpX5 	:=""
Local aCertRet	:={}
Local aAreaA:= GetArea()
Default cImp:=""                
Default nTipo:=1
If cPaisLoc=="VEN"
	If nTipo=1
		cImp:=Alltrim(Str(Year(F1_DTDIGIT))+ strzero(month(F1_DTDIGIT),2))
	Else	                                                               
		cImp:=Alltrim(Str(Year(dDatabase))+ strzero(month(dDatabase),2))
	EndIf
EndIf                    

If !Empty(cImp) 
	aCertRet:={}
	//Pega o proximo Numero do Certificado de IR e verifica se a numeracao esta dentro do controle de folios tipo RIR		
	If cPaisLoc=="VEN"
		DbSelectArea("SX5")
		If dbSeek(xFilial("SX5")+"99"+cImp)
			cImpX5 := (X5Descri())
			cImpX5 := Alltrim(StrZero(VAL(cImpX5)+1,TamSx3("FE_NROCERT")[1]- Len(cImp)))
			If RecLock("SX5",.F.)
				Replace X5_DESCRI	WITH cImpX5
				Replace X5_DESCSPA	WITH cImpX5
				Replace X5_DESCENG	WITH cImpX5
				SX5->(MsUnLock())
			EndIf
		Else
			RecLock("SX5", .T.)
				SX5->X5_TABELA 	:= '99'
				SX5->X5_FILIAL 	:= xFilial("SX5")
				SX5->X5_CHAVE  	:= cImp
				SX5->X5_DESCRI 	:= '00000001'
				SX5->X5_DESCSPA := '00000001'
				SX5->X5_DESCENG := '00000001'
				cImpX5       	:= '00000001'
			MsUnLock()
   		EndIf
		aAdd(aCertRet,cImp+cImpX5)
		aAdd(aCertRet,"   ")							
		lCertOk:=.T.

	Else
	
	
		DbSelectArea("SX5")
		If dbSeek(xFilial("SX5")+"99"+cImp)
			cImpX5 := (X5Descri())
			cImpX5 := Alltrim(StrZero(VAL(cImpX5)+1,TamSx3("FE_NROCERT")[1]))
				
			DbSelectArea("SFP")
			SFP->(dbGoTop())
			SFP->(DbSetOrder(6))
			If DbSeek(xFilial("SFP")+cFilAnt+"6") .and. cpaisLoc <> "VEN"
	           	Do While SFP->FP_FILIAL==xFilial("SFP") .And. SFP->FP_FILUSO==cFilAnt .And. Alltrim(SFP->FP_ESPECIE)=="6" 
					If SFP->FP_NUMINI <= cImpX5 .and. SFP->FP_NUMFIM >= cImpX5
						If SFP->FP_ATIVO == "1"
							If dDataBase <= SFP->FP_DTAVAL
								aAdd(aCertRet,cImpX5)
								aAdd(aCertRet,SFP->FP_NUMAUT)							
								lCertOk:=.T.
								Exit
							EndIf 
						EndIf	
					EndIf
					SFP->(dbSkip())
				End
			Else
				aAdd(aCertRet,cImpX5)
				If nTipo==1 .And. cPaisLoc=="EQU"
					aAdd(aCertRet,SF1->F1_NUMAUT)
				Else
					aAdd(aCertRet,"   ")
				EndIf							
				lCertOk:=.T.
			Endif
			If lCertOk 	
				If RecLock("SX5",.F.)
					Replace X5_DESCRI	WITH cImpX5
					Replace X5_DESCSPA	WITH cImpX5
					Replace X5_DESCENG	WITH cImpX5
					SX5->(MsUnLock())
				EndIf
	 		Endif
		Endif 				
	EndIf	
Endif       
RestArea(aAreaA)
Return aCertRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FQrIEc   ³ Autor ³ Hermes Ferreira       ³ Data ³16/12/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria a query para trazer os dados da SFE de acordo com o   ³±±
±±³          ³ Numero do certificado informado e o tipo de imposto        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ clQry - Query montada para criar o Alias                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Grava SFE e Imprimi os Certificados de Retençao            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FQrIEc()
	Local clQry	:= ""
	Local cSF3C	:= ""
	clQry := "SELECT FE_NROCERT"
	clQry += ", FE_EMISSAO "  
	clQry += ", FE_FORNECE "
	clQry += ", FE_LOJA "
	clQry += ", FE_TIPO "
	clQry += ", FE_NFISCAL "
	clQry += ", FE_SERIE "
	clQry += ", FE_VALBASE "
	clQry += ", FE_ALIQ "
	clQry += ", FE_FILIAL "
	clQry += ", FE_VALIMP "
	clQry += ", FE_RETENC "
	clQry += ", FE_CONCEPT "
	If cPaisLoc=="COL"
		cEspecE :="'" + PADR('NF',TamSx3("FE_ESPECIE")[1]) + "','" + PADR('NDP',TamSx3("FE_ESPECIE")[1])  + "','" + PADR('NCI',TamSx3("FE_ESPECIE")[1]) + "'"
		cEspecS :="'" + PADR('NDI',TamSx3("FE_ESPECIE")[1]) + "','" + PADR('NCP',TamSx3("FE_ESPECIE")[1]) + "'" 
		clQry += ", FE_ESPECIE "
		clQry += ", FE_CFO, CASE WHEN FE_ESPECIE IN (" + cEspecE + ") THEN '1' WHEN FE_ESPECIE IN (" + cEspecS + ") THEN '2' ELSE '' END FE_TIPDOC "
	EndIF
	If cPaisLoc=="EQU"
		clQry += ", FE_CLIENTE "
		clQry += ", FE_LOJCLI "
		clQry += ", FE_CODRET "	
		clQry += ", FE_NUMAUT "
		clQry += ", FE_ESPECIE "
	Endif
	clQry += " FROM "+RetSqlName("SFE")+" SFE"  
	clQry += " WHERE SFE.D_E_L_E_T_ = ' ' "
	clQry += " AND FE_FILIAL = '" + xFilial("SFE") + "' "
	clQry += " AND FE_NROCERT >= '" +cNCertIni+"'"
	clQry += " AND FE_NROCERT <= '" +cNCertFim+"'"
	If cPaisLoc$"EQU|VEN"
		If !Empty(dDtFim)
			clQry += " AND FE_EMISSAO BETWEEN'"+dtos(dDtIni)+"' AND '"+dtos(dDtFim)+"' "
		Else
			clQry += " AND FE_EMISSAO >= '"+dtos(dDtIni)+"' "
		Endif	
		If !Empty(cDocFim)
			clQry += " AND FE_NFISCAL BETWEEN '"+Alltrim(cDocIni)+"' AND '"+Alltrim(cDocFim)+"' "
		Else
			clQry += " AND FE_NFISCAL >= '"+Alltrim(cDocIni)+"' "		
		Endif	
		If nTipOpe==1//Entrada
			If !Empty(cCodFim)			
				clQry += " AND FE_FORNECE BETWEEN '"+Alltrim(cCodIni)+"' AND '"+Alltrim(cCodFim)+"' "
			Else
				clQry += " AND FE_FORNECE >= '"+Alltrim(cCodIni)+"' "
			Endif	
			If !Empty(cLojFim)
				clQry += " AND FE_LOJA BETWEEN '"+Alltrim(cLojIni)+"' AND '"+Alltrim(cLojFim)+"' "
			Else
				clQry += " AND FE_LOJA >= '"+Alltrim(cLojIni)+"' "					
			Endif
			clQry += " AND FE_FORNECE <> ''"
		Else//Saida       
			If !Empty(cCodFim)		
				clQry += " AND FE_CLIENTE BETWEEN '"+Alltrim(cCodIni)+"' AND '"+Alltrim(cCodFim)+"' "
			Else
				clQry += " AND FE_CLIENTE >= '"+Alltrim(cCodIni)+"' "
			Endif
			If !Empty(cLojFim)
				clQry += " AND FE_LOJCLI BETWEEN '"+Alltrim(cLojIni)+"' AND '"+Alltrim(cLojFim)+"' "
			Else
				clQry += " AND FE_LOJCLI >= '"+Alltrim(cLojIni)+"' "					
			Endif	
			clQry += " AND FE_CLIENTE <> ''"
		Endif             
		If !Empty(cSerFim)
			clQry += " AND FE_SERIE BETWEEN '"+Alltrim(cSerIni)+"' AND '"+Alltrim(cSerFim)+"' "
		Else
			clQry += " AND FE_SERIE >= '"+Alltrim(cSerIni)+"' "
		Endif	
		If nTipImp == 1
			clQry += " AND FE_TIPO = 'I' "
		ElseIf nTipImp == 2
			clQry += " AND FE_TIPO = 'R' "
		Endif
	Else
		If nTipImp == 1
			clQry += " AND FE_TIPO = 'I' "
		ElseIf nTipImp == 2
			clQry += " AND FE_TIPO = 'C' "
		Else
			clQry += " AND FE_TIPO = 'F' "
		EndIf
	Endif

Return clQry         


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³LocArgTRepº Autor ³ Marcos Kato        º Data ³  24/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Montagem do relatorio Certificados Pendentes        		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ EQUADOR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ImpCertPend()
Local oReport
Local aArea			:= GetArea()
Local aDadImp		:={}
Private cPerg  		:= ""    
Private aOrd		:= {}              

DbSelectArea("TMP1")
TMP1->(DbGoTop())
Do While TMP1->(!Eof())
	If !Empty(TMP1->OK)
		If nTipImp==1                                                                                    
			aAdd(aDadImp,{TMP1->D2_CLIFOR,TMP1->D2_LOJA,TMP1->D2_ESPECIE,TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_EMISSAO,TMP1->D2_CONCEPT,;
			TMP1->D2_BASIMP2,TMP1->D2_ALQIMP2,TMP1->D2_VALIMP2,;
			TMP1->D2_BASIMP3,TMP1->D2_ALQIMP3,TMP1->D2_VALIMP3,;
			TMP1->D2_BASIMP4,TMP1->D2_ALQIMP4,TMP1->D2_VALIMP4,;
			0.00,0.00,0.00})
		ElseIf nTipImp==2 
			aAdd(aDadImp,{TMP1->D2_CLIFOR,TMP1->D2_LOJA,TMP1->D2_ESPECIE,TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_EMISSAO,TMP1->D2_CONCEPT,;
			0.00,0.00,0.00,;
			0.00,0.00,0.00,;
			0.00,0.00,0.00,;
			TMP1->D2_BASIMP6,TMP1->D2_ALQIMP6,TMP1->D2_VALIMP6})
		ElseIf nTipImp==3 
			aAdd(aDadImp,{TMP1->D2_CLIFOR,TMP1->D2_LOJA,TMP1->D2_ESPECIE,TMP1->D2_DOC,TMP1->D2_SERIE,TMP1->D2_EMISSAO,TMP1->D2_CONCEPT,;
			TMP1->D2_BASIMP2,TMP1->D2_ALQIMP2,TMP1->D2_VALIMP2,;
			TMP1->D2_BASIMP3,TMP1->D2_ALQIMP3,TMP1->D2_VALIMP3,;
			TMP1->D2_BASIMP4,TMP1->D2_ALQIMP4,TMP1->D2_VALIMP4,;
			TMP1->D2_BASIMP6,TMP1->D2_ALQIMP6,TMP1->D2_VALIMP6})
		Endif
	Endif
	TMP1->(DbSkip())
End		
If Len(aDadImp)>0
	oReport :=CertPend(nTipImp,aDadImp)//TREPORT
	oReport:PrintDialog()
Endif
RestArea( aArea )
Return                                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CertPend ºAutor  ³Marcos Kato          º Data ³  16/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Estrutura do Relatorio em TREPORT                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ EQUADOR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CertPend(nTipImp,aDadImp)
Local oReport
Local oSection1,oSection2
Local cTitulo	:=STR0044//"Certificado de Retencao Pendente"
Local cPerg		:="" 
Local cDesc1	:=STR0044//"Certificado de Retencao Pendente"
Local cNumDoc	:= ""
Local cSerie	:= ""
Private cCodigo	:= ""
Private cLoja  	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias1:="SA2"
cAlias2:="SD1"
If nTipImp==1//IVA
	cDesc1	+=Space(1)+"IVA"
ElseIf nTipImp==2//IR
	cDesc1	+=Space(1)+"IR"
ElseIf nTipImp==3//IVA e IR	   
	cDesc1	+=Space(1)+"IVA"+"-"+"IR"
Endif	

DEFINE REPORT oReport NAME "FISA015" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| Fisa15Imp(oReport,nTipImp,aDadImp)} DESCRIPTION cDesc1 TOTAL IN COLUMN
   	oReport:SetPortrait(.T.)//Impressao Retrato
   	oReport:DisableOrientation()//Desabilita a mudanca de impressao                    
   	//-------------------------------------------------------------------------------------------------------
	// oSection1 = usado para montar o cabeçalho do relatorio
	//-------------------------------------------------------------------------------------------------------
	DEFINE SECTION oSection1 OF oReport TITLE OemToAnsi(STR0003) ORDERS aOrd TABLE cAlias1 TOTAL IN COLUMN//"Fornecedor"
		//oSection1:SetLineStyle()	// Impressao da descricao e conteudo do campo na mesma linha      
		DEFINE CELL NAME "cCodigo" 		OF oSection1 TITLE STR0045 		    SIZE 10 ALIGN LEFT//Codigo
		DEFINE CELL NAME "cLoja" 		OF oSection1 TITLE STR0004   		SIZE  6 ALIGN LEFT//Loja
		
		TRPosition():New(oSection1,cAlias1,1,{||xFilial("SA2")+cCodigo+cLoja})
	//----------------------------------------------------------------------------------------------------
	// oSection2 = usado para fazer a segunda quebra no relatorio
	//----------------------------------------------------------------------------------------------------
	DEFINE SECTION oSection2 OF oReport TITLE OemToAnsi("Retencao") ORDERS aOrd TABLE cAlias2 TOTAL IN COLUMN     
		DEFINE CELL NAME "cEspecie"		OF oSection2 	TITLE OemToAnsi(STR0022)	 	SIZE 10 ALIGN LEFT//"Especie"
		DEFINE CELL NAME "cNumDoc"   	OF oSection2 	TITLE OemToAnsi(STR0046) 		SIZE 32 ALIGN LEFT//"Documento"	
		DEFINE CELL NAME "cSerie"   	OF oSection2 	TITLE OemToAnsi(STR0002)     	SIZE 05 ALIGN LEFT//"Serie"	
		DEFINE CELL NAME "cEmissao"   	OF oSection2 	TITLE OemToAnsi(STR0005)   	 	SIZE 14 ALIGN LEFT//"Emissao"	
		DEFINE CELL NAME "cConcepto"   	OF oSection2 	TITLE OemToAnsi(STR0024)  		SIZE 05 ALIGN LEFT//"Concepto"			
		If nTipImp==1 .Or. nTipImp==3	 	
			DEFINE CELL NAME "nBase2" 		OF oSection2 	TITLE OemToAnsi(STR0026) 	SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Bs.IVA 30%"
			DEFINE CELL NAME "nAlq2"	    OF oSection2 	TITLE OemToAnsi(STR0027)  	SIZE 08 ALIGN RIGHT   PICTURE "@E 999.99"        //"Alq.IVA 30%"
			DEFINE CELL NAME "nValor2" 		OF oSection2 	TITLE OemToAnsi(STR0028) 	SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Vlr IVA 30%"
			DEFINE CELL NAME "nBase3" 		OF oSection2 	TITLE OemToAnsi(STR0029) 	SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Bs.IVA 70%" 
			DEFINE CELL NAME "nAlq3"	    OF oSection2 	TITLE OemToAnsi(STR0030)  	SIZE 08 ALIGN RIGHT   PICTURE "@E 999.99"        //"Alq.IVA 70%"			
			DEFINE CELL NAME "nValor3" 		OF oSection2 	TITLE OemToAnsi(STR0031) 	SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Vlr IVA 70%"
			DEFINE CELL NAME "nBase4" 		OF oSection2 	TITLE OemToAnsi(STR0032) 	SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Bs.IVA 100%"
			DEFINE CELL NAME "nAlq4"	    OF oSection2 	TITLE OemToAnsi(STR0033)  	SIZE 08 ALIGN RIGHT   PICTURE "@E 999.99"        //"Alq.IVA 100%"			
			DEFINE CELL NAME "nValor4" 		OF oSection2 	TITLE OemToAnsi(STR0034)    SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Vlr IVA 100%"
		Endif
		If nTipImp==2 .Or. nTipImp==3	 			
			DEFINE CELL NAME "nBase6" 		OF oSection2 	TITLE OemToAnsi(STR0047)	SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Bs.IR"
			DEFINE CELL NAME "nAlq6"	    OF oSection2 	TITLE OemToAnsi(STR0048)  	SIZE 08 ALIGN RIGHT   PICTURE "@E 999.99"        //"Alq.IR"			
			DEFINE CELL NAME "nValor6" 		OF oSection2 	TITLE OemToAnsi(STR0049)	SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"//"Vlr.IR"
		Endif			
		TRPosition():New(oSection2,cAlias2,2,{||xFilial("SD1")+cCodigo+cLoja})
Return oReport
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R740Imp   ºAutor  ³SSERVICE            º Data ³  12/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do Detalhe do Relatorio Grupo de Verba em TREPORT º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ EQUADOR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fisa15Imp(oReport,nTipImp,aDadImp)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Declaracao de variaveis                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oBreakVal
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)  
Local nCont		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estes DEFINE tem a finalidade de fazer a soma das colunas (SUM)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipImp==1 .Or. nTipImp==3
	DEFINE FUNCTION FROM oSection2:Cell("nBase2"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
	DEFINE FUNCTION FROM oSection2:Cell("nValor2"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
	DEFINE FUNCTION FROM oSection2:Cell("nBase3"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
	DEFINE FUNCTION FROM oSection2:Cell("nValor3"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
	DEFINE FUNCTION FROM oSection2:Cell("nBase4"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
	DEFINE FUNCTION FROM oSection2:Cell("nValor4"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
Endif
If nTipImp==2 .Or. nTipImp==3       
	DEFINE FUNCTION FROM oSection2:Cell("nBase6"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
	DEFINE FUNCTION FROM oSection2:Cell("nValor6"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da impressao do fluxo do relatório ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter(100)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Iniciando a oSection 1 com o Init()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodigo	:=aDadImp[1][1]
cLoja   :=aDadImp[1][2]
oSection1:Init()
oSection1:Cell("cCodigo"	):SetBlock({||cCodigo})
oSection1:Cell("cLoja"   	):SetBlock({||cLoja})
oSection1:PrintLine()   
oSection2:Init()
For nCont:=1 To Len(aDadImp)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua Processamento                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	oReport:IncMeter()
	If oReport:Cancel()
		Exit
	EndIf     
	 
    If cCodigo+cLoja<>aDadImp[nCont][1]+aDadImp[nCont][2] 
    	oSection2:Finish()
		oSection1:Finish()
		oSection1:Init()
		cCodigo	:=aDadImp[nCont][1]
		cLoja   :=aDadImp[nCont][2]
	    oSection1:Cell("cCodigo"	):SetBlock({||cCodigo})
		oSection1:Cell("cLoja"   	):SetBlock({||cLoja})
		oSection1:PrintLine()   
		oSection2:Init()
    Endif
	oSection2:Cell("cEspecie" ):SetBlock({||aDadImp[nCont][3]})	    
	oSection2:Cell("cNumDoc"  ):SetBlock({||aDadImp[nCont][4]})	    
	oSection2:Cell("cSerie"   ):SetBlock({||aDadImp[nCont][5]})	    
	oSection2:Cell("cEmissao" ):SetBlock({||aDadImp[nCont][6]})	    
	oSection2:Cell("cConcepto"):SetBlock({||aDadImp[nCont][7]})
	If nTipImp==1 .Or. nTipImp==3
	    oSection2:Cell("nBase2"	):SetBlock({||aDadImp[nCont][8]})
	    oSection2:Cell("nAlq2"	):SetBlock({||aDadImp[nCont][9]})
		oSection2:Cell("nValor2"):SetBlock({||aDadImp[nCont][10]})
	    oSection2:Cell("nBase3"	):SetBlock({||aDadImp[nCont][11]})
	    oSection2:Cell("nAlq3"	):SetBlock({||aDadImp[nCont][12]})	    
		oSection2:Cell("nValor3"):SetBlock({||aDadImp[nCont][13]})
	    oSection2:Cell("nBase4"	):SetBlock({||aDadImp[nCont][14]})
	    oSection2:Cell("nAlq4"	):SetBlock({||aDadImp[nCont][15]})	    
		oSection2:Cell("nValor4"):SetBlock({||aDadImp[nCont][16]})
	Endif	
	If nTipImp==2 .Or. nTipImp==3		
	    oSection2:Cell("nBase6"	):SetBlock({||aDadImp[nCont][17]})
	    oSection2:Cell("nAlq6"	):SetBlock({||aDadImp[nCont][18]})	    
		oSection2:Cell("nValor6"):SetBlock({||aDadImp[nCont][19]})
	Endif
	oSection2:PrintLine()
Next
oSection2:Finish()
oSection1:Finish()
Return Nil
            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FISA15F2   ³ Autor ³ Alfredo Medrano       ³ Data ³18/05/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ consulta que incluye SF2 para las notas de credito Colombia  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FISA15F2()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ N/A                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ clQryTl = cadena con  Query                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FISA015()                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function FISA15F2()

Local clQryTl	:= ""

	clQryTl := " UNION "
	clQryTl += " SELECT '  ' AS OK, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA "
	clQryTl += ", F2_EMISSAO, F2_DTDIGIT, F2_VALBRUT, F3_VALIMP1, F3_VALIMP2 "
	clQryTl += ", F3_VALIMP7, F3_VALIMP4, F3_BASIMP1, F3_BASIMP4, F3_BASIMP7 "
	clQryTl += ", F3_ALQIMP2, F3_ALQIMP4, F3_ALQIMP7, F4_TIPORET, F3_CFO, '2' F_TIPO, F3_ESPECIE "
	clQryTl += " FROM "+RetSqlName("SF2")+" SF2"
	clQryTl += " INNER JOIN "+RetSqlName("SF3")+" SF3"
	clQryTl += " ON SF3.D_E_L_E_T_ = ' ' AND F3_FILIAL = '" +xFilial("SF3")+"' AND F3_CLIEFOR = F2_CLIENTE "
	clQryTl += " AND F3_LOJA	= F2_LOJA AND F3_NFISCAL	= F2_DOC AND F3_SERIE = F2_SERIE "
	//NDI = Nota de débito interna. NCP = Nota de crédito proveedor
	clQryTl += " AND F3_ESPECIE IN ('"+PADR("NCP",TamSx3("F3_ESPECIE")[1])+"', '"+PADR("NDI",TamSx3("F3_ESPECIE")[1])+"')  "
	If MV_PAR01 == 1
		clQryTl += " AND F3_VALIMP2 >0 "
	ElseIf MV_PAR01 == 2
		clQryTl += " AND F3_VALIMP7 >0 "
	Else
		clQryTl += " AND F3_VALIMP4 >0 "
	EndIf
	clQryTl += " LEFT JOIN "+RetSqlName("SFE")+" SFE"
	clQryTl += " ON SFE.D_E_L_E_T_ = ' '"
	clQryTl += " AND FE_FILIAL = '" + xFilial("SFE") + "'"
	
	If MV_PAR01 == 1   
		clQryTl += " AND FE_TIPO = 'I' "
	ElseIf MV_PAR01 == 2    
		clQryTl += " AND FE_TIPO = 'C' "
	ElseIf MV_PAR01 == 3    
		clQryTl += " AND FE_TIPO = 'F' "
	EndIf
	
	clQryTl += " AND FE_FORNECE	= F2_CLIENTE "
	clQryTl += " AND FE_LOJA	= F2_LOJA "
	clQryTl += " AND FE_NFISCAL	= F2_DOC "
	clQryTl += " AND FE_SERIE	= F2_SERIE "
	
	clQryTl += " LEFT JOIN "+RetSqlName("SF4")+" SF4"
	clQryTl += " ON SF4.D_E_L_E_T_ = ' ' "
	clQryTl += " AND F4_FILIAL	= F3_FILIAL "
	clQryTl += " AND F4_CODIGO	= F3_TES "
	// clQryTl += " AND F4_CF 		= F3_CFO "
	clQryTl += " WHERE SF2.D_E_L_E_T_ = ' '"
	clQryTl += " AND F2_EMISSAO BETWEEN'"+dtos(MV_PAR02)+"' AND '"+dtos(MV_PAR03)+"'"
	clQryTl += " AND F2_FILIAL = '" +xFilial("SF2")+"'"
	If MV_PAR01 == 1
		clQryTl += " AND F2_VALIMP2 >0 "
	ElseIf MV_PAR01 == 2
		clQryTl += " AND F2_VALIMP7 >0 "
	Else
		clQryTl += " AND F2_VALIMP4 >0 "
	EndIf
	clQryTl += " AND F2_CLIENTE >= '"	+ MV_PAR04 +"'"
	clQryTl += " AND F2_LOJA >= '" 		+ MV_PAR05 +"'"
	clQryTl += " AND F2_CLIENTE <= '" 	+ MV_PAR06 +"'"
	clQryTl += " AND F2_LOJA <= '" 		+ MV_PAR07 +"'"
	clQryTl += " AND FE_FORNECE IS NULL "
	clQryTl += " AND FE_LOJA IS NULL "
	clQryTl += " AND FE_NFISCAL IS NULL "
	clQryTl += " AND FE_SERIE IS NULL "
	
	clQryTl += "  ) UNQRY " //fin de Union
	
Return clQryTl
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FIS015GR   ³ Autor ³ Alfredo Medrano       ³ Data ³18/05/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Agrupa y suma por Código Fiscal las Facturas y               ³±±
±±³          ³ notas de débito del proveedor, se restan las notas de Credito³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FIS015GR(ExpA1)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array con Facturas y notas obtenidas por el filtro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aCeRetS = Array con Fact/notas debito y credito agrupadas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FGrvCrt() Y FISA015()                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FIS015GR(alDados)
Local nTam 	:= 0
Local nTamC	:= 0
Local nX		:= 0
Local nY		:= 0
Local nlX 	:= 0
Local nValT	:= 0
Local nValR	:= 0
Local nValOp := 0
Local nPosVal	:= 0
Local nBan 	:= 0 
Local cClien	:= ""
Local cTiend	:= "" 
Local cTipo	:= ""
Local cCOF	:= ""
Local clData	:= ""
Local clDatS	:= ""
Local cEspec	:= ""
Local aNCProv:= {}
Local aConc	:= {}
Local aCeRetS:= {}
Local nCOF	:= TamSx3("F3_CFO")[1]
Default alDados := {}
nTam := Len(alDados)
//ORDENA POR CLIENTE + TIENDA +  TIPO DOCTO (ENTRADA/SALIDA) + CODIGO FISCAL  
ASORT(alDados,,,{|x,y| x[3]+x[4]+x[15]+x[14] < y[3]+y[4]+y[15]+y[14] })

// AGRUPAN Y SUMAN POR CONCEPTO
For nX := 1 to nTam
clDatS	:= SubStr(DtoS(alDados[nX][2]),5,2)+"/"+SubStr(DtoS(alDados[nX][2]),1,4)
cClien	:= alDados[nX][3]
cTiend	:= alDados[nX][4] 
cTipo	:= alDados[nX][15]
cCOF	:= alDados[nX][14]	
cEspec := PADR(alDados[nX][16],TamSx3("FE_ESPECIE")[1])

	If nTipImp == 1 .or. nTipImp == 2 //IVA ó  ICA

		While cClien == alDados[nX][3] .and. cTiend == alDados[nX][4] .and. cTipo== alDados[nX][15] // verifica  CLIENTE, TIENDA Y  TIPO DOCTO (ENTRADA = 1 / SALIDA = 2)
			
				nValT := nValT + alDados[nX][8]
				nValR := nValR + alDados[nX][12]
				nValOp:= nValOp + alDados[nX][11]
		
			nlX++
			nX++
			
			if nX > Len(alDados)
		   		Exit
			Endif
			
		EndDo
	Else // FUENTE
		While cClien == alDados[nX][3] .and. cTiend == alDados[nX][4] .and. cTipo== alDados[nX][15] .and. cCOF== alDados[nX][14]  // verifica  CLIENTE, TIENDA,  TIPO DOCTO (ENTRADA = 1 / SALIDA = 2) Y CODIGO FISCAL
		
			nValT := nValT + alDados[nX][8]
			nValR := nValR + alDados[nX][12]
			
			nlX++
			nX++
			
			if nX > Len(alDados)
		   		Exit
			Endif
			
		EndDo
	EndIF
	nX := nlX
	// NCP = NOTA DE CREDITO DEL PROVEEDOR.  NDI = NOTA DE DEBITO INTERNA   	
	If PADR(alDados[nX][16],TamSx3("FE_ESPECIE")[1]) != PADR('NCP',TamSx3("FE_ESPECIE")[1]) .AND. PADR(alDados[nX][16],TamSx3("FE_ESPECIE")[1]) != PADR('NDI',TamSx3("FE_ESPECIE")[1])  
	// Factura entrada Proveedor y nota de debito
		aadd(aCeRetS,{alDados[nX][1],;	// [1]	Numero Certificado
		alDados[nX][2],;	// [2]	Data Emissao
		alDados[nX][3],;	// [3]	Codigo do Fornecedor
		alDados[nX][4],;	// [4]	Loja
		alDados[nX][5],;	// [5]	Tipo
		alDados[nX][6],;	// [6]	Numero da fatura
		alDados[nX][7],;	// [7]	Serie da fatura
		nValT,;			// [8]	Base de calculo da retenção
		alDados[nX][9],;	// [9]	Aliquota para o Calculo
		alDados[nX][10],;	// [10]Filial que está gerando o certificado
		nValOp,;			// [11]Valor do imposto da retenção
		nValR,;			// [12]Valor da retenção
		alDados[nX][13],;	// [13]Codigo Fiscal da Operação
		alDados[nX][14],;	// [14]Colombia Codigo Fiscal
		alDados[nX][15],;	// [15] Colombia Tipo doc 1= Entrada 2 =salida
		Iif(nTipImp == 3,FIS015VS(alDados[nX][14]), ""),;   // [16] Colombia Codigos Fiscales de Salida
		""})   // [17] Tipo (C-Cliente\F-Fornecedor)
	Else
	// Notas Credito
		aadd(aNCProv, {;
			alDados[nX][3],;	// [1]	Codigo do Fornecedor
			alDados[nX][15],;	// [2] Colombia Tipo doc 1= Entrada 2 =salida
			alDados[nX][4],; 	// [3]	Loja
			nValT,;			// [4]	Base de calculo da retenção
			nValR,;			// [5]	Valor da retenção
			alDados[nX][14],; // [6] Colombia Codigo Fiscal
			alDados[nX][6],;  // [7] Numero da fatura
			nValOp;			// [8]Valor do imposto da retenção
			})	
	EndIf

	nValT := 0
	nValR := 0
	nValOp:= 0

Next 

nTam := Len(aCeRetS)
nTamC := Len(aNCProv)
nlX := 0
If nTamC > 0 .and. nTam > 0 
		
	If nTipImp == 1 .or. nTipImp == 2  // IVA  / ICA		
		For nX := 1 to nTam	
			cClien	:= aCeRetS[nX][3]
			cTiend	:= aCeRetS[nX][4] 
			For nY := 1 to nTamC
				If cClien == aNCProv[nY][1] .and. cTiend == aNCProv[nY][3]
					aCeRetS[nX][8] := aCeRetS[nX][8] - aNCProv[nY][4] //resta notas credito proveedor
					aCeRetS[nX][11] := aCeRetS[nX][11] - aNCProv[nY][8] //resta Iva Operacion, solo se mostrara en Reporte IVA
					aCeRetS[nX][12]:= aCeRetS[nX][12] - aNCProv[nY][5] 
				EndIf
			Next 				
		Next					
	Else //FUENTE
	//Se Resta el valor de la Nota de Crédito mediante la configuración de la relación de códigos Fiscales	
		For nX := 1 to nTam
			cClien	:= aCeRetS[nX][3]
			cTiend	:= aCeRetS[nX][4] 
			For nY := 1 to nTamC
				If cClien == aNCProv[nY][1] .and. cTiend == aNCProv[nY][3]
					nPosVal:= aScan(aNCProv,{|x| x[1] == cClien .AND. x[3] == cTiend .AND. x[6] $ aCeRetS[nX][16] .AND. x[7] == aNCProv[nY][7]  }) //CLIENTE Y TIENDA Y COF SALIDA
					IF nPosVal > 0
						aCeRetS[nX][8] := aCeRetS[nX][8] - aNCProv[nPosVal][4]
						aCeRetS[nX][12]:= aCeRetS[nX][12] - aNCProv[nPosVal][5] 
					EndIF
				EndIf
			Next 				
		Next

	EndIf
		
EndIf

Return aCeRetS
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FIS015VS   ³ Autor ³ Alfredo Medrano       ³ Data ³18/05/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Obtiene los Cod. Fiscales relacionados al Cod. Fiscal        ³±±
±±³          ³ de la Factura de Entrada.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FIS015VS(ExpC1)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo Fiscal de Entrada                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cCOFS = Cadena con Cod Fiscales                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FGrvCrt() Y FISA015()                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FIS015VS(cConc)
Local aArea		:= GetArea()
local cFilCWF := xFilial('CWF')
local cCOFS := ""

If !Empty(cConc) 
	dbselectArea('CWF')
	CWF->(DbSetOrder(1))  
	CWF->(DbSeek(xFilial('CWF')+cConc)) //CWF_FILIAL+CWF_COFIEN+CWF_COFISA
	While CWF->(!Eof()) .AND. cFilCWF == CWF->CWF_FILIAL .AND. PADR(CWF->CWF_COFIEN,TamSx3("FE_CFO")[1]) == PADR(cConc,TamSx3("FE_CFO")[1])
		cCOFS += CWF->CWF_COFISA + "|"
		CWF->(DbSkip())
	Enddo

EndIf
RestArea(aArea)
Return cCOFS
