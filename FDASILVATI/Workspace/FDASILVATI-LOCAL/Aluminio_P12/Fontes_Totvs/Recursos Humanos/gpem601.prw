#INCLUDE "rwmake.ch"
#include "protheus.CH"   
#INCLUDE "HEADERGD.CH"
#INCLUDE "GPEM601.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM601   º Autor ³ WAGNER MONTENEGRO  º Data ³  30/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Manutenção das Tabelas de Dados do Homolognet              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Brasil                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºMarcia Moura³30/12/10³29311/2010³Correção cons.   padrão do RV_Homol   º±±  
±±ºChristiane V³11/01/11³27639/2010³Implementada funcao de aplicacaoatualiº±±
±±º            ³        ³          ³zador do Homolognet.			      º±± 
±±ºMarcia Moura³30/12/10³27639/2010³Correção da versao P11                º±±  
±±ºMauricio MR ³21/01/11³01677/2011³Ajustes para considerar a data de     º±±
±±º            ³        ³          ³demissao a partir da tabela de resci- º±±
±±º            ³        ³          ³sao (SRG)	  						  º±± 
±±ºMauricio MR ³07/02/11³00573/2011³Ajuste para evitar error.log na apli- º±±
±±º            ³        ³          ³cacao de filtro a tabela RGW.		  º±±
±±ºMauricio MR ³16/02/11³02998/2011³Remodelada a Query para exibir todas  º±±
±±º            ³        ³          ³as rescisoes de todas as filiais. 	  º±±  
±±º            ³        ³          ³Ajuste para gravar a filial do funcio-º±±
±±º            ³        ³          ³nario na geracao dos reguistros das   º±±
±±º            ³        ³          ³tabelas RGW,RGY,RGX e RGZ.			  º±±
±±ºLuis Ricardo³02/06/11³10937/2011³Tratamento de Novos Descontos: (A14)  º±±
±±ºCinalli	   ³        ³		   ³Compensacao Dias de Salario Ferias Mesº±±
±±º            ³        ³		   ³de Afastamento e (A15) Complementacao º±±
±±º            ³        ³		   ³IRRF Mes de Quitacao nas funcoes	  º±±
±±º            ³        ³		   ³GPEM601RGY e GPEM601V04. Inclusao dos º±±
±±º            ³        ³		   ³Afastam. Q7 e Z20 na funcao GPEM601RGZº±±
±±º            ³        ³		   ³Criacao da funcao estatica lEditColDB º±±
±±º            ³        ³		   ³com o mesmo nome da funcao padrao da  º±±
±±º            ³        ³		   ³BrGetDDB para impedir a digitacao di- º±±
±±º            ³        ³		   ³retamente na celula da grid e gerar	  º±±
±±º            ³        ³		   ³ERROR.LOG. Esta ocorrencia eh devido  º±±
±±º            ³        ³		   ³ao fato desta rotina ter sido escrita º±±
±±º            ³        ³		   ³diferente do padrao de enchoice/acols.º±±
±±º            ³        ³		   ³OBSERVACAO IMPORTANTE: NAO DEVE SER	  º±±
±±º            ³        ³		   ³APAGADA.							  º±±
±±ºEmerson     ³10/06/11³13085/2011³Atender a Nova Interface Totvs 11.5   º±±
±±ºCampos	   ³        ³		   ³utilizando a funcao MsAdvSize( p/     º±±
±±º            ³        ³		   ³flexibilidade  da tela de acordo      º±±
±±º            ³        ³		   ³com a resolucao).               	  º±±
±±º            ³        ³		   ³Alterado o Label dos campos Filial e  º±±
±±º            ³        ³		   ³Matricula da funcao GPEM601PSQ()   	  º±±
±±ºRenata      ³19/08/11³20307/2011³Ajuste na tela, no tamanho dos campos º±±
±±º            ³        ³		   ³(incluido no array aCampo  tamanho dosº±±
±±º            ³        ³		   ³campos)								  º±±
±±³Allyson M.  ³09/12/11³30952/2011³- Correcao nna nomenclatura dos itens º±±
±±³            ³        ³  	 TECLQG³  da funcao GPEM601RGZ.   			  º±±
±±³Mariana M.  ³26/12/13³TIDFOI    ³Ajuste para que a coluna matricula apaº±±
±±³            ³        ³  	       ³reça com o nome correto               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601()

Local nX		:= 0
Local cString	:= "TMPTRB"
Local aStruSRA	:= {}
Local sStruSRG	:= {}
Local sStruRGW	:= {}
Local aStruct	:= {}
Local cIndex
Local cNomeArq
Local cAliasTRB	:= "TRB"
Local aIndex	:= {}  
Local cMatRGW

//-- Verifica a aplicacao do compatibilizador para o Sistema Homolognet
If !fVerUPDHomo()
   Return
Endif

Private cCadastro := STR0001 //"Homolognet"
Private aRotina := MenuDef()
Private aCampos := { 		{TitSX3("RA_FILIAL"	)[1]		,"RA_FILIAL"	,"",TamSx3("RA_FILIAL")[1],00,""}	,; //Campo 01- SRA
							{TitSX3("RA_MAT"	)[1]		,"RA_MAT"		,"",TamSx3("RA_MAT")[1],00,""} 	,; //Campo 02- SRA
							{TitSX3("RA_NOME"	)[1]		,"RA_NOME"		,"",TamSx3("RA_NOME")[1],00,""} 	,; //Campo 03- SRA
							{TitSX3("RA_CC"		)[1]		,"RA_CC"  		,"",TamSx3("RA_CC")[1],00,""} 		,; //Campo 04- SRA
							{TitSX3("RG_DATADEM")[1]		,"RG_DATADEM"	,"",10,00,""} 						,; //Campo 06- SRG
							{TitSX3("RG_DATAHOM")[1]		,"RG_DATAHOM"	,"",10,00,""} 						,; //Campo 07- SRG
							{TitSX3("RGW_NUMID"	)[1]		,"RGW_NUMID"	,"",TamSx3("RGW_NUMID")[1],00,""}  ,; //Campo 08- RGW
							{TitSX3("RA_ADMISSA")[1]		,"RA_ADMISSA"	,"",10,00,""}   					,; //Campo 05- SRA
						  	{""							 	,"GHOSTCOL"		,"",00,00,""} }
Private aHom	:=	{"RGW","RGW","RGW","RGX","RGZ","RGY"}

DbSelectArea("SRA")
aStruSRA:=DbStruct()
DbSelectArea("SRG")
aStruSRG:=DbStruct()
DbSelectArea("RGW")
aStruRGW:=DbStruct()

AaDd(aStruct,{aCampos[1][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[1][2]})][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[1][2]})][3],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[1][2]})][4]}) // FILIAL
AaDd(aStruct,{aCampos[2][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[2][2]})][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[2][2]})][3],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[2][2]})][4]}) // MATRICULA
AaDd(aStruct,{aCampos[3][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[3][2]})][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[3][2]})][3],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[3][2]})][4]}) // NOME
AaDd(aStruct,{aCampos[4][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[4][2]})][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[4][2]})][3],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[4][2]})][4]}) // CENTRO DE CUSTO
AaDd(aStruct,{aCampos[5][2],aStruSRG[ AsCan(aStruSRG,{|x|x[1]==aCampos[5][2]})][2],aStruSRG[ AsCan(aStruSRG,{|x|x[1]==aCampos[5][2]})][3],aStruSRG[ AsCan(aStruSRG,{|x|x[1]==aCampos[5][2]})][4]}) // DEMISSAO
AaDd(aStruct,{aCampos[6][2],aStruSRG[ AsCan(aStruSRG,{|x|x[1]==aCampos[6][2]})][2],aStruSRG[ AsCan(aStruSRG,{|x|x[1]==aCampos[6][2]})][3],aStruSRG[ AsCan(aStruSRG,{|x|x[1]==aCampos[6][2]})][4]}) // HOMOLOGACAO
AaDd(aStruct,{aCampos[7][2],aStruRGW[ AsCan(aStruRGW,{|x|x[1]==aCampos[7][2]})][2],aStruRGW[ AsCan(aStruRGW,{|x|x[1]==aCampos[7][2]})][3],aStruRGW[ AsCan(aStruRGW,{|x|x[1]==aCampos[7][2]})][4]}) // NUM ID
AaDd(aStruct,{aCampos[8][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[8][2]})][2],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[8][2]})][3],aStruSRA[ AsCan(aStruSRA,{|x|x[1]==aCampos[8][2]})][4]}) // ADMISSAO
AaDd(aStruct,{"GHOSTCOL","C",1,0})
cNomeArq:= CriaTrab("",.F.)
cIndex  := cNomeArq
cChave  := "RA_FILIAL+RA_MAT+DTOS(RG_DATADEM)+DTOS(RG_DATAHOM)"
dbCreate( cNomeArq, aStruct )
USE &cNomeArq	Alias Trb  NEW
dbSelectArea("TRB")
IndRegua("TRB",cIndex,cChave,,,STR0002)   //"Selecionando Registros..."

#IFDEF TOP
  	cQuery	:="SELECT DISTINCT SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_NOME,SRA.RA_CC,SRG.RG_DATADEM,SRA.RA_ADMISSA,SRG.RG_DATAHOM,RGW.RGW_NUMID,SRA.RA_ADMISSA "
	cQuery	+="FROM "+RETSQLNAME("SRA")+" SRA,"+RETSQLNAME("SRG")+" SRG,"+RETSQLNAME("RGW")+" RGW "
	cQuery	+="WHERE SRA.RA_FILIAL=SRG.RG_FILIAL AND "
	cQuery	+="      RGW.RGW_FILIAL=SRG.RG_FILIAL AND "
	cQuery	+=" 	 SRG.RG_MAT=SRA.RA_MAT AND RGW.RGW_MAT=SRG.RG_MAT AND "
	cQuery	+="		 RGW.RGW_HOMOL=SRG.RG_DATAHOM AND "
	cQuery	+="		 SRA.D_E_L_E_T_ = '' AND SRG.D_E_L_E_T_ = '' AND RGW.D_E_L_E_T_ = '' "
	cQuery 	:= ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cString, .F., .T.)	
	TMPTRB->(DbGoTop())
	If TMPTRB->(EOF()) .and. TMPTRB->(BOF())
	   Help(" ",1,"RECNO")
	Else	
		While !TMPTRB->(EOF())                            
			If TRB->(RecLock("TRB",.T.))
				For nX := 1 to Len( aStruct )
					If aStruct[nX,1]<>"GHOSTCOL"
						TRB->( FieldPut( nX,If(aStruct[nX][2]=="D",STOD(&("TMPTRB->"+(aCampos[nX][2]))),&("TMPTRB->"+(aCampos[nX][2])) ) ) )
					Endif
				Next
				TRB->(MsUnlock())
			Endif	
			TMPTRB->(DbSkip())
		Enddo
		TRB->(DbGoTop())
	Endif	
#ELSE
	DbSelectArea("RGW")
	RGW->(DbGoTop())
	cMatRGW:=RGW->RGW_FILIAL+RGW->RGW_MAT
	While !RGW->(EOF())
		If SRG->(DbSeek(xFilial("SRG",RGW->RGW_FILIAL)+RGW->RGW_MAT)) .AND. SRA->(DbSeek(xFilial("SRA",RGW->RGW_FILIAL)+RGW->RGW_MAT)) .AND. RGW->RGW_HOMOL==SRG->RG_DATAHOM
			If TRB->(RecLock("TRB",.T.))
				TRB->RA_FILIAL	:=SRA->RA_FILIAL
				TRB->RA_MAT		:=SRA->RA_MAT
				TRB->RA_NOME	:=SRA->RA_NOME
				TRB->RA_CC  	:=SRA->RA_CC    
				TRB->RG_DATADEM	:=SRG->RG_DATADEM
				TRB->RG_DATAHOM	:=SRG->RG_DATAHOM
				TRB->RGW_NUMID	:=RGW->RGW_NUMID
				TRB->RA_ADMISSA	:=SRA->RA_ADMISSA
				TRB->(MsUnlock())
			Endif				
		Endif
		RGW->(DbSkip())
		While (RGW->RGW_FILIAL+RGW->RGW_MAT)==cMatRGW
			If (RGW->RGW_FILIAL+RGW->RGW_MAT)==cMatRGW
				RGW->(DbSkip())
			Else
				Exit
			Endif
		Enddo
		cMatRGW:=RGW->RGW_FILIAL+RGW->RGW_MAT
	Enddo			
	TRB->(DbGoTop()) 
#ENDIF

DbSelectArea("TRB")

If TRB->(EOF()) .and. TRB->(BOF())		
	Help(" ",1,"RECNO")
Else	
	  mBrowse( 6, 1,22,75,"TRB",aCampos,,,,,GPEM601LGD("TRB"))           
Endif

If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()
EndIf

If Select("TMPTRB") > 0
	dbSelectArea("TMPTRB")
	dbCloseArea()
EndIf 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601MAN ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de Manutenção Homolognet		  					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601MAN()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601MAN( cAlias, nReg, nOpcX )

Local aPos		:= {000,000,200,538}
Local nModelo	:= 3
Local lF3		:= .F.
Local lMemoria	:= .T.
Local lColumn	:= .F.                                                               
Local caTela	:= ""
Local lNoFolder	:= .F.

Local lProperty 
Local nX,nY
Local oGroup,oFont
LOCAL aTELA[0][0]
LOCAL aGETS[0]  

Local aIndexRGW	:= {}
Local aIndexRGX	:= {}
Local aIndexRGY	:= {}
Local aIndexRGZ	:= {}

Local aAdvSize		:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aInfoAdvSize	:= {}

Local aObj2Coords	:= {}
Local aAdv2Size		:= {}
Local aObj2Size     := {}
Local aInfo2AdvSize := {}

Local aObj3Coords	:= {}
Local aAdv3Size		:= {}
Local aObj3Size		:= {}
Local aInfo3AdvSize := {}

Local aObj4Coords	:= {}
Local aAdv4Size		:= {}
Local aObj4Size		:= {}
Local aInfo4AdvSize := {}

Private oSButInc2,oSButAlt2,oSButCan
Private oSButInc3,oSButAlt3,oSButDel3
Private oSButInc4,oSButAlt4,oSButDel4
Private oSButInc5,oSButAlt5,oSButDel5
Private oSButInc6,oSButAlt6,oSButDel6

Private aIndex		:= {} 
Private bFiltraRGW	:= {|| FilBrowse("RGW",@aIndexRGW,@cCondRGW)}
Private bFiltraRGX	:= {|| FilBrowse("RGX",@aIndexRGX,@cCondRGX)}
Private bFiltraRGY	:= {|| FilBrowse("RGY",@aIndexRGY,@cCondRGY)}
Private bFiltraRGZ	:= {|| FilBrowse("RGZ",@aIndexRGZ,@cCondRGZ)}

Private oPanel1,oPanel2,oPanel3,oPanel4,oPanel5,oPanel6
Private aCpoRGW1	:= {}, aCpoRGW2		:= {}, aCpoRGW3		:= {}
Private aSizeRGW1	:= {}, aSizeRGW2	:= {}, aSizeRGW3	:= {}
Private aCpoRGX		:= {}
Private aCpoRGZ		:= {}
Private aCpoRGY		:= {}
Private aCpoEnch	:= {}
Private aAltRGW1	:= {}, aAltRGW2	:= {}, aAltRGW3	:= {}
Private aAltRGX		:= {}
Private aAltRGZ		:= {}
Private aAltRGY		:= {}
Private aAlterEnch	:= {}
Private aPadraoRGW	:= {}
Private aPadraoRGX	:= {}
Private aPadraoRGZ	:= {}
Private aPadraoRGY	:= {}
Private oGetD
Private aXTELA[0][0]
Private aXGETS[0]
Private bRefresh
Private nOpca		:= 0
Private oDlg
Private oFolder

//							"Dados Iniciais", "Dados de Férias", "Dados de 13º", "Dados Financeiros", "Movimentações", "Descontos da Rescisão"
Private aFolder := { STR0003, STR0004, STR0005, STR0006, STR0007, STR0008 }
Private cCondRGW	:= "RGW_FILIAL=='"	+xFilial('RGW',TRB->RA_FILIAL)+"' .AND. RGW_MAT==TRB->RA_MAT" 
Private cCondRGX  	:= "RGX_FILIAL=='"	+xFilial('RGX',TRB->RA_FILIAL)+"' .AND. RGX_MAT==TRB->RA_MAT .AND. RGX_TPRESC=='1' .AND. RGX_HOMOL==TRB->RG_DATAHOM" 
Private cCondRGY  	:= "RGY_FILIAL=='"	+xFilial('RGY',TRB->RA_FILIAL)+"' .AND. RGY_MAT==TRB->RA_MAT .AND. RGY_TPRESC=='1' .AND. RGY_HOMOL==TRB->RG_DATAHOM" 
Private cCondRGZ  	:= "RGZ_FILIAL=='"	+xFilial('RGZ',TRB->RA_FILIAL)+"' .AND. RGZ_MAT==TRB->RA_MAT .AND. RGZ_TPRESC=='1' .AND. RGZ_HOMOL==TRB->RG_DATAHOM" 

RGW->(DbSeek(xFilial("RGW",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)+'1'))
RGX->(DbSeek(xFilial("RGX",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)))
RGZ->(DbSeek(xFilial("RGZ",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)))
RGY->(DbSeek(xFilial("RGY",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)))

Eval( bFiltraRGW )
Eval( bFiltraRGX )
Eval( bFiltraRGZ )
Eval( bFiltraRGY )

aAdvSize        := MsAdvSize()
aInfoAdvSize    := { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 100 , .T. , .T. ,.T.} )
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aObjSize    := MsObjSize( aInfoAdvSize , aObjCoords ) // Tratamento odlg

//Utilizado na getdados da primeira aba do folder
aAdv2Size    := aClone(aObjSize[2])
aInfo2AdvSize := { 0 , 0 , aAdv2Size[4] , aAdv2Size[3] , 2 , 2 }
aAdd( aObj2Coords , { 000 , 100 , .T. , .T. } )
aObj2Size := MsObjSize( aInfo2AdvSize , aObj2Coords)

//Utilizado nas listbox das demais abas 
aAdv3Size    := aClone(aObjSize[2])
aInfo3AdvSize := { 0 , 0 , aAdv3Size[3] , aAdv3Size[4] , 2 , 2 }
aAdd( aObj3Coords , { 000 , 100 , .T. , .T., .T. } )
aAdd( aObj3Coords , { 000 , 040 , .T. , .F. } )
aObj3Size := MsObjSize( aInfo3AdvSize , aObj3Coords )

//Utilizado na getdados da primeira aba do folder
aAdv4Size    := aClone(aObj2Size[1])
aInfo4AdvSize := { 0 , 0 , aAdv4Size[3] , aAdv4Size[4] , 5 , 5 }
aAdd( aObj4Coords , { 000 , 000 , .T. , .T. } )
aObj4Size := MsObjSize( aInfo4AdvSize , aObj4Coords)

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE STR0009 PIXEL	// "Manutenção Homolognet"

	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] ),(( aObjSize[1,4])*0.18 )		LABEL TitSX3("RA_MAT")[1] OF oDlg PIXEL	// "Matricula:"
		oGroup:oFont:= oFont
	@ aObjSize[1,1] , (( aObjSize[1,4])*0.185 ) GROUP oGroup TO aObjSize[1,3],((aObjSize[1,4])*0.87)	LABEL TitSX3("RA_NOME")[1] OF oDlg PIXEL	// "Nome:"
 		oGroup:oFont:= oFont
	@ aObjSize[1,1] , ((aObjSize[1,4])*0.875) GROUP oGroup TO  aObjSize[1,3] ,aObjSize[1,4]		   	LABEL TitSX3("RA_ADMISSA")[1] OF oDlg PIXEL	// "Admiss„o:"
   	   	oGroup:oFont:= oFont

	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,2]) * 2.5)		SAY TRB->RA_MAT     			SIZE 050,10 OF oDlg PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.2)		SAY OemToAnsi(TRB->RA_NOME) 	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.89) 	SAY Dtoc(TRB->RA_ADMISSA)		SIZE 050,10 OF oDlg PIXEL FONT oFont
		
	oFolder := TFolder():New(aObjSize[2,1], aObjSize[2,2], aFolder, aFolder, oDlg,,,, .T., ,aObjSize[2,3], aObjSize[2,4] )
	oPanel1 := TPanel():New(aObj2Size[1,1],aObj2Size[1,2],'',oFolder:aDialogs[1],, .T., .T.,, ,aObj2Size[1,3], aObj2Size[1,4],.F.,.F. )
	oPanel2 := TPanel():New(aObj3Size[1,1],aObj3Size[1,2],'',oFolder:aDialogs[2],, .T., .T.,, ,aObj3Size[1,3], aObj3Size[2,4],.F.,.F. )
	oPanel3 := TPanel():New(aObj3Size[1,1],aObj3Size[1,2],'',oFolder:aDialogs[3],, .T., .T.,, ,aObj3Size[1,3], aObj3Size[2,4],.F.,.F. )
	oPanel4 := TPanel():New(aObj3Size[1,1],aObj3Size[1,2],'',oFolder:aDialogs[4],, .T., .T.,, ,aObj3Size[1,3], aObj3Size[2,4],.F.,.F. )
	oPanel5 := TPanel():New(aObj3Size[1,1],aObj3Size[1,2],'',oFolder:aDialogs[5],, .T., .T.,, ,aObj3Size[1,3], aObj3Size[2,4],.F.,.F. )
	oPanel6 := TPanel():New(aObj3Size[1,1],aObj3Size[1,2],'',oFolder:aDialogs[6],, .T., .T.,, ,aObj3Size[1,3], aObj3Size[2,4],.F.,.F. )
	
	oBrowRGW2	:= BrGetDDB():New(aObj3Size[1,1],aObj3Size[1,2],aObj3Size[1,3]-5,aObj3Size[1,4],,,,oPanel2,,,,,,,,,,,,.F.,'RGW',.T.,,.F.,,, )
	oBrowRGW3	:= BrGetDDB():New(aObj3Size[1,1],aObj3Size[1,2],aObj3Size[1,3]-5,aObj3Size[1,4],,,,oPanel3,,,,,,,,,,,,.F.,'RGW',.T.,,.F.,,, )
	oBrowRGX	:= BrGetDDB():New(aObj3Size[1,1],aObj3Size[1,2],aObj3Size[1,3]-5,aObj3Size[1,4],,,,oPanel4,,,,,,,,,,,,.F.,'RGX',.T.,,.F.,,, )
	oBrowRGZ 	:= BrGetDDB():New(aObj3Size[1,1],aObj3Size[1,2],aObj3Size[1,3]-5,aObj3Size[1,4],,,,oPanel5,,,,,,,,,,,,.F.,'RGZ',.T.,,.F.,,, )
	oBrowRGY 	:= BrGetDDB():New(aObj3Size[1,1],aObj3Size[1,2],aObj3Size[1,3]-5,aObj3Size[1,4],,,,oPanel6,,,,,,,,,,,,.F.,'RGY',.T.,,.F.,,, )           
	
	oBrowRGW2:bDelOk	:= {||.t.}
	oBrowRGW3:bDelOk	:= {||.t.}
	oBrowRGX:bDelOk		:= {||.t.}
	oBrowRGZ:bDelOk		:= {||.t.}
	oBrowRGY:bDelOk		:= {||.t.}

oBrowRGW2:AddColumn(TCColumn():New(TitSX3("RGW_DTINI" )[1],{||RGW->RGW_DTINI}	,PESQPICT("RGW","RGW_DTINI"),,,'LEFT' ,TAMSX3("RGW_DTINI"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW2:AddColumn(TCColumn():New(TitSX3("RGW_DTFIM" )[1],{||RGW->RGW_DTFIM}	,PESQPICT("RGW","RGW_DTFIM"),,,'LEFT' ,TAMSX3("RGW_DTFIM"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW2:AddColumn(TCColumn():New(TitSX3("RGW_QUIT"  )[1],{||RGW->RGW_QUIT}	,PESQPICT("RGW","RGW_QUIT" ),,,'LEFT' ,TAMSX3("RGW_QUIT"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW2:AddColumn(TCColumn():New(TitSX3("RGW_FALT"  )[1],{||RGW->RGW_FALT}	,PESQPICT("RGW","RGW_FALT" ),,,'RIGHT',TAMSX3("RGW_FALT"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW2:AddColumn(TCColumn():New(TitSX3("RGW_ALT"   )[1],{||RGW->RGW_ALT}	,PESQPICT("RGW","RGW_ALT"  ),,,'RIGHT',TAMSX3("RGW_ALT"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW2:AddColumn(TCColumn():New("", ,,,,'LEFT',,.F.,.F.,,,,.F.,))

oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_DTINI" )[1]+"   ",{||RGW->RGW_DTINI}	,PESQPICT("RGW","RGW_DTINI"		),,,'LEFT' ,TAMSX3("RGW_DTINI" )[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_QUIT"  )[1]+"   ",{||RGW->RGW_QUIT}	,PESQPICT("RGW","RGW_QUIT"		),,,'LEFT' ,TAMSX3("RGW_QUIT"  )[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_VALP13")[1]+"   ",{||RGW->RGW_VALP13}	,PESQPICT("RGW","RGW_VALP13"	),,,'RIGHT',TAMSX3("RGW_VALP13"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M01"   )[1]+"   ",{||RGW->RGW_M01}		,PESQPICT("RGW","RGW_M01"		),,,'RIGHT',TAMSX3("RGW_M01"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M02"   )[1]+"   ",{||RGW->RGW_M02}		,PESQPICT("RGW","RGW_M02"		),,,'RIGHT',TAMSX3("RGW_M02"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M03"   )[1]+"   ",{||RGW->RGW_M03}		,PESQPICT("RGW","RGW_M03"		),,,'RIGHT',TAMSX3("RGW_M03"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M04"   )[1]+"   ",{||RGW->RGW_M04}		,PESQPICT("RGW","RGW_M04"		),,,'RIGHT',TAMSX3("RGW_M04"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M05"   )[1]+"   ",{||RGW->RGW_M05}		,PESQPICT("RGW","RGW_M05"		),,,'RIGHT',TAMSX3("RGW_M05"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M06"   )[1]+"   ",{||RGW->RGW_M06}		,PESQPICT("RGW","RGW_M06"		),,,'RIGHT',TAMSX3("RGW_M06"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M07"   )[1]+"   ",{||RGW->RGW_M07}		,PESQPICT("RGW","RGW_M07"		),,,'RIGHT',TAMSX3("RGW_M07"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M08"   )[1]+"   ",{||RGW->RGW_M08}		,PESQPICT("RGW","RGW_M08"		),,,'RIGHT',TAMSX3("RGW_M08"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M09"   )[1]+"   ",{||RGW->RGW_M09}		,PESQPICT("RGW","RGW_M09"		),,,'RIGHT',TAMSX3("RGW_M09"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M10"   )[1]+"   ",{||RGW->RGW_M10}		,PESQPICT("RGW","RGW_M10"		),,,'RIGHT',TAMSX3("RGW_M10"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M11"   )[1]+"   ",{||RGW->RGW_M11}		,PESQPICT("RGW","RGW_M11"		),,,'RIGHT',TAMSX3("RGW_M11"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_M12"   )[1]+"   ",{||RGW->RGW_M12}		,PESQPICT("RGW","RGW_M12"		),,,'RIGHT',TAMSX3("RGW_M12"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New(TitSX3("RGW_ALT"   )[1]+"   ",{||RGW->RGW_ALT}		,PESQPICT("RGW","RGW_ALT"		),,,'RIGHT',TAMSX3("RGW_ALT"	)[1],.F.,.F.,,,,.F.,))
oBrowRGW3:AddColumn(TCColumn():New("", ,,,,'RIGHT',,.F.,.F.,,,,.F.,))

oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_TPREG" )[1]+"   ",{||RGX->RGX_TPREG} 	,PESQPICT("RGX","RGX_TPREG"		),,,'LEFT' ,TAMSX3("RGX_TPREG"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_MESANO")[1]+"   ",{||RGX->RGX_MESANO}	,PESQPICT("RGX","RGX_MESANO"	),,,'LEFT' ,TAMSX3("RGX_MESANO"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_FORSAL")[1]+"   ",{||RGX->RGX_FORSAL}	,PESQPICT("RGX","RGX_FORSAL"	),,,'LEFT' ,TAMSX3("RGX_FORSAL"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_TPSAL" )[1]+"   ",{||RGX->RGX_TPSAL}	,PESQPICT("RGX","RGX_TPSAL"		),,,'LEFT' ,TAMSX3("RGX_TPSAL"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_CODRUB")[1]+"   ",{||RGX->RGX_CODRUB}	,PESQPICT("RGX","RGX_CODRUB"	),,,'LEFT' ,TAMSX3("RGX_CODRUB"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_VALRUB")[1]+"   ",{||RGX->RGX_VALRUB}	,PESQPICT("RGX","RGX_VALRUB"	),,,'RIGHT',TAMSX3("RGX_VALRUB"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_PROD"  )[1]+"   ",{||RGX->RGX_PROD}		,PESQPICT("RGX","RGX_PROD"		),,,'LEFT' ,TAMSX3("RGX_PROD"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_VALBC" )[1]+"   ",{||RGX->RGX_VALBC}	,PESQPICT("RGX","RGX_VALBC"		),,,'RIGHT',TAMSX3("RGX_VALBC"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_QTDPRO")[1]+"   ",{||RGX->RGX_QTDPRO}	,PESQPICT("RGX","RGX_QTDPRO"	),,,'RIGHT',TAMSX3("RGX_QTDPRO"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_PERC"  )[1]+"   ",{||RGX->RGX_PERC}		,PESQPICT("RGX","RGX_PERC"		),,,'RIGHT',TAMSX3("RGX_PERC"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_QTDHOR")[1]+"   ",{||RGX->RGX_QTDHOR}	,PESQPICT("RGX","RGX_QTDHOR"	),,,'RIGHT',TAMSX3("RGX_QTDHOR"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_SALLIQ")[1]+"   ",{||RGX->RGX_SALLIQ}	,PESQPICT("RGX","RGX_SALLIQ"	),,,'RIGHT',TAMSX3("RGX_SALLIQ"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_TRIBUT")[1]+"   ",{||RGX->RGX_TRIBUT}	,PESQPICT("RGX","RGX_TRIBUT"	),,,'LEFT' ,TAMSX3("RGX_TRIBUT"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_INTBC" )[1]+"   ",{||RGX->RGX_INTBC}	,PESQPICT("RGX","RGX_INTBC"		),,,'LEFT' ,TAMSX3("RGX_INTBC"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_QTDDSR")[1]+"   ",{||RGX->RGX_QTDDSR}	,PESQPICT("RGX","RGX_QTDDSR"	),,,'LEFT' ,TAMSX3("RGX_QTDDSR"	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New(TitSX3("RGX_ALT"   )[1]+"   ",{||RGX->RGX_ALT   }	,PESQPICT("RGX","RGX_ALT"   	),,,'LEFT' ,TAMSX3("RGX_ALT"   	)[1],.F.,.F.,,,,.F.,))
oBrowRGX:AddColumn(TCColumn():New("", ,,,,'RIGHT',,.F.,.F.,,,,.F.,))

oBrowRGZ:AddColumn(TCColumn():New(TitSX3("RGZ_DTMVTO")[1]+"   ",{||RGZ->RGZ_DTMVTO}	,PESQPICT("RGZ","RGZ_DTMVTO"	),,,'LEFT' ,TAMSX3("RGZ_DTMVTO"	)[1],.F.,.F.,,,,.F.,))
oBrowRGZ:AddColumn(TCColumn():New(TitSX3("RGZ_MOTIVO")[1]+"   ",{||RGZ->RGZ_MOTIVO}	,PESQPICT("RGZ","RGZ_MOTIVO"	),,,'LEFT' ,TAMSX3("RGZ_MOTIVO"	)[1],.F.,.F.,,,,.F.,))
oBrowRGZ:AddColumn(TCColumn():New(TitSX3("RGZ_ALT"   )[1]+"   ",{||RGZ->RGZ_ALT   }	,PESQPICT("RGZ","RGZ_ALT"   	),,,'LEFT' ,TAMSX3("RGZ_ALT"   	)[1],.F.,.F.,,,,.F.,))
oBrowRGZ:AddColumn(TCColumn():New("",	,,,,'LEFT',,.F.,.F.,,,,.F.,))
		  			
oBrowRGY:AddColumn(TCColumn():New(TitSX3("RGY_TPREG" )[1]+"   ",{||RGY->RGY_TPREG}	,PESQPICT("RGY","RGY_TPREG"		),,,'LEFT' ,TAMSX3("RGY_TPREG"	)[1],.F.,.F.,,,,.F.,))
oBrowRGY:AddColumn(TCColumn():New(TitSX3("RGY_CODIGO")[1]+"   ",{||RGY->RGY_CODIGO}	,PESQPICT("RGY","RGY_CODIGO"	),,,'LEFT' ,TAMSX3("RGY_CODIGO"	)[1],.F.,.F.,,,,.F.,))
oBrowRGY:AddColumn(TCColumn():New(TitSX3("RGY_VALHOR")[1]+"   ",{||RGY->RGY_VALHOR}	,PESQPICT("RGY","RGY_VALHOR"	),,,'RIGHT',TAMSX3("RGY_VALHOR"	)[1],.F.,.F.,,,,.F.,))
oBrowRGY:AddColumn(TCColumn():New(TitSX3("RGY_TRIBUT")[1]+"   ",{||RGY->RGY_TRIBUT}	,PESQPICT("RGY","RGY_TRIBUT"	),,,'LEFT' ,TAMSX3("RGY_TRIBUT"	)[1],.F.,.F.,,,,.F.,))
oBrowRGY:AddColumn(TCColumn():New(TitSX3("RGY_ALT"   )[1]+"   ",{||RGY->RGY_ALT   }	,PESQPICT("RGY","RGY_ALT"   	),,,'LEFT' ,TAMSX3("RGY_ALT"   	)[1],.F.,.F.,,,,.F.,))
oBrowRGY:AddColumn(TCColumn():New("",	,,,,'LEFT',,.F.,.F.,,,,.F.,))

For nX = 1 to Len(aHom)
    DbSelectarea(aHom[nX])
Next

For nX = 1 to Len(aHom)
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek(aHom[nX])
	While !Eof() .And. SX3->X3_ARQUIVO == aHom[nX]
		If !("FILIAL" $ SX3->X3_CAMPO) .And. cNivel >= SX3->X3_NIVEL .And. X3Uso(SX3->X3_USADO)
		   If aHom[nX] == "RGW"
	  			AADD(aCpoRGW1,SX3->X3_CAMPO)
	  			AADD(aCpoRGW2,SX3->X3_CAMPO)
	  			AADD(aCpoRGW3,SX3->X3_CAMPO)
	  		Elseif aHom[nX] == "RGX"
	  			AADD(aCpoRGX,SX3->X3_CAMPO)
	  		Elseif aHom[nX] == "RGZ"
	  			AADD(aCpoRGZ,SX3->X3_CAMPO)                      
	  		Elseif aHom[nX] == "RGY"	  			  		
	  			AADD(aCpoRGY,SX3->X3_CAMPO)                                                                                            
	  		Endif
		EndIf
		DbSkip()
	End
	If nX <= 3
	   If nX==1
   		RegToMemory(aHom[nX],.F.,.T.)
	  		aCpoRGW1:={	"RGW_FILIAL","RGW_MAT","RGW_HOMOL","RGW_TPRESC","RGW_JTCUMP","RGW_COMPSA","RGW_FM13","RGW_PER13","RGW_QTDE13",;
  						"RGW_MA13","RGW_FMFER","RGW_PERFER","RGW_QTDFER","RGW_MAFER","RGW_FMAV","RGW_QTDEAV","RGW_MAAV","RGW_DAVISO","RGW_NUMID","RGW_CCUSTO"}
			oEnch1 := MsMGet():New(aHom[1], nReg, 2, , ,, aCpoRGW1, {aObj4Size[1,1],aObj4Size[1,2],aObj4Size[1,3]-15,aObj4Size[1,4]-3}, aCpoRGW1, nModelo, ,, ,oPanel1,lF3,lMemoria,lColumn, caTela,lNoFolder, lProperty)
      Elseif nX==2
			RegToMemory(aHom[nX],.F.,.T.)      
			aCpoRGW2:={	"RGW_TPREG","RGW_DTINI","RGW_DTFIM","RGW_QUIT","RGW_FALT","RGW_ALT"}
      Elseif nX==3
			RegToMemory(aHom[nX],.F.,.T.)      
			aCpoRGW3:={	"RGW_TPREG","RGW_DTINI","RGW_QUIT","RGW_VALP13","RGW_M01","RGW_M02","RGW_M03",;
						"RGW_M04","RGW_M05","RGW_M06","RGW_M07","RGW_M08","RGW_M09","RGW_M10","RGW_M11","RGW_M12","RGW_ALT"}
		Endif		
	Endif
	aTELA:=aClone(aXTELA)
	aGETS:=aClone(aXGETS)
Next	

AaDd(aPadraoRGW,{"RGW_FILIAL", TRB->RA_FILIAL})
AaDd(aPadraoRGW,{"RGW_MAT",    RGW->RGW_MAT   })
AaDd(aPadraoRGW,{"RGW_HOMOL",  RGW->RGW_HOMOL })
AaDd(aPadraoRGW,{"RGW_TPRESC", RGW->RGW_TPRESC})
AaDd(aPadraoRGW,{"RGW_JTCUMP", RGW->RGW_JTCUMP})
AaDd(aPadraoRGW,{"RGW_COMPSA", RGW->RGW_COMPSA})
AaDd(aPadraoRGW,{"RGW_FM13",   RGW->RGW_FM13  })
AaDd(aPadraoRGW,{"RGW_PER13",  RGW->RGW_PER13 })
AaDd(aPadraoRGW,{"RGW_QTDE13", RGW->RGW_QTDE13})
AaDd(aPadraoRGW,{"RGW_MA13",   RGW->RGW_MA13  })
AaDd(aPadraoRGW,{"RGW_FMFER",  RGW->RGW_FMFER })
AaDd(aPadraoRGW,{"RGW_PERFER", RGW->RGW_PERFER})
AaDd(aPadraoRGW,{"RGW_QTDFER", RGW->RGW_QTDFER})
AaDd(aPadraoRGW,{"RGW_MAFER",  RGW->RGW_MAFER })
AaDd(aPadraoRGW,{"RGW_FMAV",   RGW->RGW_FMAV  })
AaDd(aPadraoRGW,{"RGW_QTDEAV", RGW->RGW_QTDEAV})
AaDd(aPadraoRGW,{"RGW_MAAV",   RGW->RGW_MAAV  })
AaDd(aPadraoRGW,{"RGW_DAVISO", RGW->RGW_DAVISO})
AaDd(aPadraoRGW,{"RGW_NUMID",  RGW->RGW_NUMID })
AaDd(aPadraoRGW,{"RGW_CCUSTO", RGW->RGW_CCUSTO})

AaDd(aPadraoRGX,{"RGX_FILIAL"	, xFilial("RGX",TRB->RA_FILIAL) })
AaDd(aPadraoRGX,{"RGX_MAT"		, TRB->RA_MAT    })
AaDd(aPadraoRGX,{"RGX_HOMOL"	, TRB->RG_DATAHOM})
AaDd(aPadraoRGX,{"RGX_TPRESC"	, "1"            })//Tipo de Rescisão
AaDd(aPadraoRGX,{"RGX_ALT"		, RGX->RGX_ALT})

AaDd(aPadraoRGZ,{"RGZ_FILIAL"	, xFilial("RGZ",TRB->RA_FILIAL) })
AaDd(aPadraoRGZ,{"RGZ_MAT"		, TRB->RA_MAT    })
AaDd(aPadraoRGZ,{"RGZ_HOMOL"	, TRB->RG_DATAHOM})
AaDd(aPadraoRGZ,{"RGZ_TPRESC"	, "1"            })//Tipo de Rescisão
AaDd(aPadraoRGZ,{"RGZ_ALT"		, RGZ->RGZ_ALT})

AaDd(aPadraoRGY,{"RGY_FILIAL"	, xFilial("RGY",TRB->RA_FILIAL) })
AaDd(aPadraoRGY,{"RGY_MAT"		, TRB->RA_MAT    })
AaDd(aPadraoRGY,{"RGY_HOMOL"	, TRB->RG_DATAHOM})
AaDd(aPadraoRGY,{"RGY_TPRESC"	, "1"            })//Tipo de Rescisão
AaDd(aPadraoRGY,{"RGY_ALT"		, RGY->RGY_ALT})

aAltRGW1:= aClone(aCpoRGW1)
aAltRGW2:={"RGW_DTINI","RGW_DTFIM","RGW_QUIT","RGW_FALT"}
aAltRGW3:={"RGW_DTINI","RGW_QUIT","RGW_VALP13","RGW_M01","RGW_M02","RGW_M03","RGW_M04","RGW_M05","RGW_M06","RGW_M07","RGW_M08","RGW_M09","RGW_M10","RGW_M11","RGW_M12"}							
aAltRGX :={"RGX_TPREG","RGX_MESANO","RGX_FORSAL","RGX_TPSAL", "RGX_CODRUB","RGX_VALRUB","RGX_PROD",  "RGX_VALBC", "RGX_QTDPRO","RGX_PERC",  "RGX_QTDHOR","RGX_SALLIQ","RGX_TRIBUT","RGX_INTBC", "RGX_QTDDSR"}
aAltRGZ :={"RGZ_MOTIVO","RGZ_DTMVTO"}
aAltRGY :={"RGY_TPREG","RGY_CODIGO","RGY_VALHOR","RGY_TRIBUT"}

// O primeiro painel com os dados do funcionario nao podem ser alterados
oPanel1:lReadOnly := .T.

oPanel2:Hide()
oPanel3:Hide()
oPanel4:Hide()
oPanel5:Hide()
oPanel6:Hide()

oFolder:bSetOption:={|nAtu| GPEM601FLD(nAtu,oFolder:nOption,nReg,nOpcX,oDlg,oFolder)}
bRefresh	:= {|| oDlg:oFolder:Refresh() }

oSButInc2 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+10,04,{||GPEM601UPD(2,nReg,nOpcX,aAltRGW2,.T.,.F.)},oPanel2,.T.,STR0010+" "+STR0004 )//"Incluir dados de Férias"
oSButInc3 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+10,04,{||GPEM601UPD(3,nReg,nOpcX,aAltRGW3,.T.,.F.)},oPanel3,.T.,STR0010+" "+STR0005 )//"Incluir dados de 13º"
oSButInc4 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+10,04,{||GPEM601UPD(4,nReg,nOpcX,aAltRGX ,.T.,.F.)},oPanel4,.T.,STR0010+" "+STR0006 )//"Incluir dados Financeiros"
oSButInc5 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+10,04,{||GPEM601UPD(5,nReg,nOpcX,aAltRGZ ,.T.,.F.)},oPanel5,.T.,STR0010+" "+STR0007 )//"Incluir Movimentações"
oSButInc6 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+10,04,{||GPEM601UPD(6,nReg,nOpcX,aAltRGY ,.T.,.F.)},oPanel6,.T.,STR0010+" "+STR0008 )//"Incluir descontos da Rescisão"

oSButAlt2 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+50,11,{||GPEM601UPD(2,nReg,nOpcX,aAltRGW2,.F.,.F.)},oPanel2,.T.,STR0011+" "+STR0004	,{||IF(!RGW->(EOF()) .and. !RGW->(BOF()),.T.,.F.)})//"Editar dados de Férias"
oSButAlt3 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+50,11,{||GPEM601UPD(3,nReg,nOpcX,aAltRGW3,.F.,.F.)},oPanel3,.T.,STR0011+" "+STR0005	,{||IF(!RGW->(EOF()) .and. !RGW->(BOF()),.T.,.F.)})//"Editar dados de 13º"
oSButAlt4 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+50,11,{||GPEM601UPD(4,nReg,nOpcX,aAltRGX ,.F.,.F.)},oPanel4,.T.,STR0011+" "+STR0006	,{||IF(!RGX->(EOF()) .and. !RGX->(BOF()),.T.,.F.)})//"Editar dados Financeiros"
oSButAlt5 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+50,11,{||GPEM601UPD(5,nReg,nOpcX,aAltRGZ ,.F.,.F.)},oPanel5,.T.,STR0011+" "+STR0007	,{||IF(!RGZ->(EOF()) .and. !RGZ->(BOF()),.T.,.F.)})//"Editar Movimentações"
oSButAlt6 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+50,11,{||GPEM601UPD(6,nReg,nOpcX,aAltRGY ,.F.,.F.)},oPanel6,.T.,STR0011+" "+STR0008	,{||IF(!RGY->(EOF()) .and. !RGY->(BOF()),.T.,.F.)})//"Editar descontos da Rescisão"

oSButDel2 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+90,03,{||GPEM601Del(2,nReg,nOpcX,aAltRGW2,.F.,.F.)},oPanel2,.T.,STR0012+" "+STR0004	,{||IF(!RGW->(EOF()) .and. !RGW->(BOF()),.T.,.F.)})//"Excluir dados de Férias"
oSButDel3 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+90,03,{||GPEM601Del(3,nReg,nOpcX,aAltRGW3,.F.,.F.)},oPanel3,.T.,STR0012+" "+STR0005	,{||IF(!RGW->(EOF()) .and. !RGW->(BOF()),.T.,.F.)})//"Excluir dados de 13º"
oSButDel4 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+90,03,{||GPEM601Del(4,nReg,nOpcX,aAltRGX ,.F.,.F.)},oPanel4,.T.,STR0012+" "+STR0005	,{||IF(!RGX->(EOF()) .and. !RGX->(BOF()),.T.,.F.)})//"Excluir dados Financeiros"
oSButDel5 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+90,03,{||GPEM601Del(5,nReg,nOpcX,aAltRGZ ,.F.,.F.)},oPanel5,.T.,STR0012+" "+STR0006	,{||IF(!RGZ->(EOF()) .and. !RGZ->(BOF()),.T.,.F.)})//"Excluir Movimentações"
oSButDel6 := SButton():New( aObj3Size[2,1]+10,aObj3Size[2,2]+90,03,{||GPEM601Del(6,nReg,nOpcX,aAltRGY ,.F.,.F.)},oPanel6,.T.,STR0012+" "+STR0007	,{||IF(!RGY->(EOF()) .and. !RGY->(BOF()),.T.,.F.)})//"Excluir descontos da Rescisão"

oSButCan := SButton():New( aObjSize[3,1]+5,aObjSize[3,4]-25,2,{||oDlg:End(),nOpca:=0},oDlg,.T.,,)

ACTIVATE MSDIALOG oDlg CENTERED 

EndFilBrw("RGW",aIndexRGW)
EndFilBrw("RGX",aIndexRGX)
EndFilBrw("RGZ",aIndexRGZ)
EndFilBrw("RGY",aIndexRGY)

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601TOK ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de Validação da Enchoice Homolognet		  		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601TOK()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  												       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601TOK(nFolder,lNovo)
Local lRet		:= .T.
Local aTOkCpos	:= {}
Local cRetMens	:= ""
Local nX
Local nRegRGW, nRegRGY, nRegRGZ, nRegRGX

If nFolder == 2
	nRegRGW:=RGW->(Recno())
	If RGW->(DbSeek(xFilial("RGW",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)+"1"+DTOS(M->RGW_DTINI)))
		If !lNovo .AND. RGW->(Recno())<>nRegRGW .or. lNovo
			lRet:=.F.
			MsgAlert(STR0013)//"Periodo aquisitivo já cadastrado!"
		Endif	
	Endif
	RGW->(DbGoTo(nRegRGW))
	If lRet
		oDlg2:End()
	Endif	
Elseif nFolder==3
	nRegRGW:=RGW->(Recno())
	If RGW->(DbSeek(xFilial("RGW",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)+"2"+DTOS(M->RGW_DTINI))) 
		If !lNovo .AND. RGW->(Recno())<>nRegRGW .or. lNovo
			lRet:=.F.
			MsgAlert(STR0014)//"Exercicio já cadastrado!"
		Endif
	Endif
	RGW->(DbGoTo(nRegRGW))
	If lRet
		oDlg3:End()
	Endif	
Elseif nFolder==4
	If Empty(M->RGX_PROD) .AND. M->RGX_CODRUB='003'
		lRet:=.F.
	  	AaDd(aTOkCpos,{TitSX3("RGX_PROD"  )[1]})
	Endif
	If M->RGX_VALBC==0 .AND. M->RGX_CODRUB$'003/013/014/018/019'
		lRet:=.F.
	  	AaDd(aTOkCpos,{TitSX3("RGX_VALBC" )[1]})
	Endif
	If M->RGX_QTDPRO==0 .AND. M->RGX_CODRUB=='003'
		lRet:=.F.
	  	AaDd(aTOkCpos,{TitSX3("RGX_QTDPRO")[1]})
	Endif
	If M->RGX_PERC==0 .AND. M->RGX_CODRUB$'004/012/013/014/018/019'
		lRet:=.F.
	  	AaDd(aTOkCpos,{TitSX3("RGX_PERC"  )[1]})
	Endif 
	//If M->RGX_QTDHOR==0 .AND. M->RGX_CODRUB$'004/005/012/015/016'
	If M->RGX_QTDHOR==0 .AND. M->RGX_TPREG=='1' .AND. M->RGX_CODRUB $ '004/012/015/016/035' .or. M->RGX_QTDHOR==0 .AND. M->RGX_TPREG=='1' .AND. M->RGX_CODRUB=='005' .AND. M->RGX_TPSAL=='1'
		lRet:=.F.
	  	AaDd(aTOkCpos,{TitSX3("RGX_QTDHOR")[1]})
	Endif
	If M->RGX_QTDDSR==0 .AND. M->RGX_MESANO=="999999"                          
		lRet:=.F.
	  	AaDd(aTOkCpos,{TitSX3("RGX_QTDDSR")[1]})
	Endif
	If EMPTY(M->RGX_TPSAL) .AND. M->RGX_FORSAL$'1/3'
		lRet:=.F.
	  	AaDd(aTOkCpos,{TitSX3("RGX_TPSAL" )[1]})
	Endif	
	If !lRet
		For nX:=1 to Len(aTOkCpos)
			cRetMens+="'"+aTOkCpos[nX,1]+"'"
			If Len(aTOkCpos)>nX .and. Len(aTOkCpos)>(nX+1)
				cRetMens+=", "
			Elseif Len(aTOkCpos)>1 .and. Len(aTOkCpos)==(nX+1)
				cRetMens+=" e "
			Endif
	   Next
	   cRetMens+="' "
	   If Len(aTOkCpos)>1
		   MsgAlert(STR0015+cRetMens+STR0016)//"Os campos: " //" são de preenchimento obrigatório!"
		Else 
			MsgAlert(STR0017+cRetMens+STR0018)//"O campo " //" é de preenchimento obrigatório!"
		Endif
	Else
		nRegRGX:=RGX->(Recno())
		If RGX->(DbSeek(xFilial("RGX",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)+M->RGX_MESANO+M->RGX_TPREG+M->RGX_CODRUB)) 
			If !lNovo .and.  RGX->(Recno())<>nRegRGX .or. lNovo
				lRet:=.F.
				MsgAlert(STR0019)//"O Tipo e Código de Rubrica informados para o período já existe na base de dados!"
			Endif
		Endif
		RGX->(DbGoTo(nRegRGX))
		If lRet
			oDlg4:End()
		Endif
	Endif
Elseif nFolder==5
		nRegRGZ:=RGZ->(Recno())
		If RGZ->(DbSeek(xFilial("RGZ",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)+M->RGZ_MOTIVO+DTOS(M->RGZ_DTMVTO))) 
			If !lNovo .AND. RGZ->(Recno())<>nRegRGZ .or. lNovo
				lRet:=.F.
				MsgAlert(STR0020)//"Movimentação já informada!"
			Endif
		Endif
		RGZ->(DbGoTo(nRegRGZ))
		If lRet
			oDlg5:End()
		Endif		
Elseif nFolder==6
		nRegRGY:=RGY->(Recno())
		If RGY->(DbSeek(xFilial("RGY",TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)+M->RGY_CODIGO))
			If !lNovo .AND. RGY->(Recno())<>nRegRGY .or. lNovo
				lRet:=.F.
				MsgAlert(STR0021)//"Desconto já informado!"
			Endif	
		Endif
		RGY->(DbGoTo(nRegRGY))
		If lRet
			oDlg6:End()
		Endif
Endif 

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601FLD ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de Controle dos Folders de Edição Homolognet		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601FLD()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601FLD(nFldDes,nFldAtu,nReg,nOpcX,oDlg,oFolder)
Local lRet		:= .T.
Local nAlias	:= 0
Local nX

If nOpcx==2
	oSButInc2:Hide()
	oSButInc3:Hide()
	oSButInc4:Hide()
	oSButInc5:Hide()
	oSButInc6:Hide()

	oSButAlt2:Hide()
	oSButAlt3:Hide()
	oSButAlt4:Hide()
	oSButAlt5:Hide()
	oSButAlt6:Hide()

	oSButDel2:Hide()
	oSButDel3:Hide()
	oSButDel4:Hide()
	oSButDel5:Hide()
	oSButDel6:Hide()
Endif

RGX->(Eval( bFiltraRGX ))
RGZ->(Eval( bFiltraRGZ ))
RGY->(Eval( bFiltraRGY ))

If nFldAtu==1
	oPanel1:Hide()
Elseif nFldAtu==2
	oPanel2:Hide()
Elseif nFldAtu==3
	oPanel3:Hide()   
Elseif nFldAtu==4
	oPanel4:Hide()                
Elseif nFldAtu==5
	oPanel5:Hide()                
Elseif nFldAtu==6
	oPanel6:Hide()                
Endif
oFolder:Refresh()

If nFldDes==1
	For nX := 1 to Len(aPadraoRGW)
	    aPadraoRGW[nX,2]:=RGW->&(aPadraoRGW[nX,1]) 
	Next
  	oPanel1:Show()	
Elseif nFldDes==2
	cCondRGW := "RGW_FILIAL=='"+xFilial('RGW',TRB->RA_FILIAL)+"' .AND. RGW_MAT==TRB->RA_MAT .AND. RGW_TPRESC=='1' .AND. RGW_HOMOL==TRB->RG_DATAHOM .AND. RGW_TPREG=='1'" 
	RGW->(Eval( bFiltraRGW))
	oBrowRGW2:GoTop()
  	oPanel2:Show()
Elseif nFldDes==3
	cCondRGW := "RGW_FILIAL=='"+xFilial('RGW',TRB->RA_FILIAL)+"' .AND. RGW_MAT==TRB->RA_MAT .AND. RGW_TPRESC=='1' .AND. RGW_HOMOL==TRB->RG_DATAHOM .AND. RGW_TPREG=='2'" 
	RGW->(Eval( bFiltraRGW))
	oBrowRGW3:GoTop()
  	oPanel3:Show()                
Elseif nFldDes==4
  	oPanel4:Show()   
Elseif nFldDes==5
  	oPanel5:Show()                
Elseif nFldDes==6
  	oPanel6:Show()   
Endif
oFolder:nOption

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601UPD ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de Edição e Visualização Homolognet	       		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601UPD()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION GPEM601UPD(nFolder,nReg,nOpcX,aAlt01,lNovo,lPdr)
Local aPos		:= {}
Local nModelo	:= 3
Local lF3		:= .F.
Local lMemoria	:= .T.
Local lColumn	:= .F.
Local caTela	:= ""
Local lNoFolder	:= .F.
Local lProperty	:= .T.

Local oFont,oGroup
Local oPnl2,oPnl3,oPnl4,oPnl5,oPnl6
Local aButtons	:= {}
Local nX 
Local nOpcao	:=	0

Local aAdvSize		:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aInfoAdvSize	:= {}

Local aObj2Coords	:= {}
Local aAdv2Size		:= {}
Local aObj2Size     := {}
Local aInfo2AdvSize := {}

Private lNovo2	:=	lNovo
Private oDlg2,oDlg3,oDlg4,oDlg5,oDlg6
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
Private aTrocaF3	:= {}
Private oEnch,oEnch1,oEnch2,oEnch3,oEnch4,oEnch5,oEnch6

aAdvSize        := MsAdvSize(,.T.,370)
aInfoAdvSize    := { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 100 , .T. , .T., .T. } )
aObjSize    := MsObjSize( aInfoAdvSize , aObjCoords ) // Tratamento odlg

aAdv2Size    := aClone(aObjSize[2])
aInfo2AdvSize := { 0,0 , aAdv2Size[4] , aAdv2Size[3] , 3 , 5 }
aAdd( aObj2Coords , { 000 , 000 , .T. , .T. } )
aObj2Size := MsObjSize( aInfo2AdvSize , aObj2Coords)

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
	   	   	
If nFolder==2
	DEFINE MSDIALOG oDlg2 FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE STR0004+" - "+If(lNovo,STR0010,STR0011)	 PIXEL//"Dados de Férias" //"Inclusão","Alteração"
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] ),(( aObjSize[1,4])*0.18 )		LABEL TitSX3("RA_MAT")[1] OF oDlg2 PIXEL				// "Matricula:" OemToAnsi(STR0031)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , (( aObjSize[1,4])*0.185 ) GROUP oGroup TO aObjSize[1,3],((aObjSize[1,4])*0.87)	LABEL TitSX3("RA_NOME")[1] OF oDlg2 PIXEL				// "Nome:" OemToAnsi(STR0032)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , ((aObjSize[1,4])*0.875)   GROUP oGroup TO  aObjSize[1,3] ,aObjSize[1,4]		   	LABEL TitSX3("RA_ADMISSA")[1] OF oDlg2 PIXEL	// "Admiss„o:"
   	   	oGroup:oFont:= oFont
 	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,2]) * 2.5)		SAY TRB->RA_MAT					SIZE 050,10 OF oDlg2 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.2)		SAY OemToAnsi(TRB->RA_NOME) 	SIZE 146,10 OF oDlg2 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.89) 	SAY Dtoc(TRB->RA_ADMISSA)		SIZE 050,10 OF oDlg2 PIXEL FONT oFont
Elseif nFolder==3					
	DEFINE MSDIALOG oDlg3 FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE STR0005+" - "+If(lNovo,STR0010,STR0011)	 PIXEL	//"Dados de 13º" //"Inclusão","Alteração"
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] ),(( aObjSize[1,4])*0.18 )		LABEL TitSX3("RA_MAT")[1] OF oDlg3 PIXEL				// "Matricula:" OemToAnsi(STR0031)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , (( aObjSize[1,4])*0.185 ) GROUP oGroup TO aObjSize[1,3],((aObjSize[1,4])*0.87)	LABEL TitSX3("RA_NOME")[1] OF oDlg3 PIXEL				// "Nome:" OemToAnsi(STR0032)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , ((aObjSize[1,4])*0.875)   GROUP oGroup TO  aObjSize[1,3] ,aObjSize[1,4]		   	LABEL TitSX3("RA_ADMISSA")[1] OF oDlg3 PIXEL	// "Admiss„o:"
   	   	oGroup:oFont:= oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,2]) * 2.5)		SAY TRB->RA_MAT					SIZE 050,10 OF oDlg3 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.2)		SAY OemToAnsi(TRB->RA_NOME) 	SIZE 146,10 OF oDlg3 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.89) 	SAY Dtoc(TRB->RA_ADMISSA)		SIZE 050,10 OF oDlg3 PIXEL FONT oFont
Elseif nFolder==4
	DEFINE MSDIALOG oDlg4 FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE STR0006+" - "+If(lNovo,STR0010,STR0011)	 PIXEL	//"Dados Financeiros" //"Inclusão","Alteração"
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] ),(( aObjSize[1,4])*0.18 )		LABEL TitSX3("RA_MAT")[1] OF oDlg4 PIXEL				// "Matricula:" OemToAnsi(STR0031)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , (( aObjSize[1,4])*0.185 ) GROUP oGroup TO aObjSize[1,3],((aObjSize[1,4])*0.87)	LABEL TitSX3("RA_NOME")[1]	OF oDlg4 PIXEL				// "Nome:" OemToAnsi(STR0032)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , ((aObjSize[1,4])*0.875)   GROUP oGroup TO  aObjSize[1,3] ,aObjSize[1,4]		   	LABEL TitSX3("RA_ADMISSA")[1] OF oDlg4 PIXEL	// "Admiss„o:"
   	   	oGroup:oFont:= oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,2]) * 2.5)		SAY TRB->RA_MAT					SIZE 050,10 OF oDlg4 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.2)		SAY OemToAnsi(TRB->RA_NOME) 	SIZE 146,10 OF oDlg4 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.89) 	SAY Dtoc(TRB->RA_ADMISSA)		SIZE 050,10 OF oDlg4 PIXEL FONT oFont
Elseif nFolder==5
	DEFINE MSDIALOG oDlg5 FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE STR0007+" - "+If(lNovo,STR0010,STR0011)	 PIXEL	//"Movimentações"   //"Inclusão","Alteração"
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] ),(( aObjSize[1,4])*0.18 )		LABEL TitSX3("RA_MAT")[1] OF oDlg5 PIXEL				// "Matricula:" OemToAnsi(STR0031)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , (( aObjSize[1,4])*0.185 ) GROUP oGroup TO aObjSize[1,3],((aObjSize[1,4])*0.87)	LABEL TitSX3("RA_NOME")[1]	OF oDlg5 PIXEL				// "Nome:" OemToAnsi(STR0032)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , ((aObjSize[1,4])*0.875)   GROUP oGroup TO  aObjSize[1,3] ,aObjSize[1,4]		   	LABEL TitSX3("RA_ADMISSA")[1] OF oDlg5 PIXEL	// "Admiss„o:"
   	   	oGroup:oFont:= oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,2]) * 2.5)		SAY TRB->RA_MAT					SIZE 050,10 OF oDlg5 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.2)		SAY OemToAnsi(TRB->RA_NOME) 	SIZE 146,10 OF oDlg5 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.89) 	SAY Dtoc(TRB->RA_ADMISSA)		SIZE 050,10 OF oDlg5 PIXEL FONT oFont
Elseif nFolder==6 
	DEFINE MSDIALOG oDlg6 FROM  aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE STR0008+" - "+If(lNovo,STR0010,STR0011)	 PIXEL	//"Descontos da Rescisão"  //"Inclusão","Alteração"
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] ),(( aObjSize[1,4])*0.18 )		LABEL TitSX3("RA_MAT")[1] OF oDlg6 PIXEL				// "Matricula:" OemToAnsi(STR0031)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , (( aObjSize[1,4])*0.185 ) GROUP oGroup TO aObjSize[1,3],((aObjSize[1,4])*0.87)	LABEL TitSX3("RA_NOME")[1]	OF oDlg6 PIXEL				// "Nome:" OemToAnsi(STR0032)
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , ((aObjSize[1,4])*0.875) 	  GROUP oGroup TO  aObjSize[1,3] ,aObjSize[1,4]		   	LABEL TitSX3("RA_ADMISSA")[1] OF oDlg6 PIXEL	// "Admiss„o:"
   	   	oGroup:oFont:= oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,2]) * 2.5)		SAY TRB->RA_MAT					SIZE 050,10 OF oDlg6 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.2)		SAY OemToAnsi(TRB->RA_NOME) 	SIZE 146,10 OF oDlg6 PIXEL FONT oFont
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.89) 	SAY Dtoc(TRB->RA_ADMISSA)		SIZE 050,10 OF oDlg6 PIXEL FONT oFont
Endif 

oPnl2 := TPanel():New(aObjSize[1,3],aObj2Size[1,2],'',oDlg2,, .T., .T.,, ,aObj2Size[1,3]+5, aObj2Size[1,4],.F.,.F. )
oPnl3 := TPanel():New(aObjSize[1,3],aObj2Size[1,2],'',oDlg3,, .T., .T.,, ,aObj2Size[1,3]+5, aObj2Size[1,4],.F.,.F. )
oPnl4 := TPanel():New(aObjSize[1,3],aObj2Size[1,2],'',oDlg4,, .T., .T.,, ,aObj2Size[1,3]+5, aObj2Size[1,4],.F.,.F. )
oPnl5 := TPanel():New(aObjSize[1,3],aObj2Size[1,2],'',oDlg5,, .T., .T.,, ,aObj2Size[1,3]+5, aObj2Size[1,4],.F.,.F. )
oPnl6 := TPanel():New(aObjSize[1,3],aObj2Size[1,2],'',oDlg6,, .T., .T.,, ,aObj2Size[1,3]+5, aObj2Size[1,4],.F.,.F. )

oPnl2:Hide()
oPnl3:Hide()
oPnl4:Hide()
oPnl5:Hide()
oPnl6:Hide() 
//Posicao dos MsMGet's
aPos := {aObj2Size[1,1],aObj2Size[1,2],aObj2Size[1,4],aObj2Size[1,3]+5}

If nFolder==2   
	RegToMemory(aHom[2],lNovo,lPdr)
	oEnch2 := MsMGet():New(aHom[2], nReg, nOpcX, , ,, aAltRGW2, aPos, aAltRGW2, nModelo, ,, ,oPnl2,lF3,lMemoria,lColumn, caTela,lNoFolder, lProperty)
	aTELA:=aClone(aXTELA)
	aGETS:=aClone(aXGETS)
	oPnl2:Show()
	ACTIVATE MSDIALOG oDlg2 CENTERED ON INIT EnchoiceBar(oDlg2, {||IIF(Obrigatorio(oEnch2:aGets,oEnch2:aTela) .and. GPEM601TOk(nFolder,lNovo),IIF(GPEM601GRV(aCpoRGW2,nOpcX,nFolder,lNovo),nOpcao:=1,{||nOpcao:=0,oDlg2:End()}),nOpcao:=0)},{||oDlg2:End()},,aButtons) // Botão Cancelar
Elseif nFolder==3
	RegToMemory(aHom[3],lNovo,lPdr)					
	oEnch3 := MsMGet():New(aHom[3], nReg, nOpcX, /*aCRA*/, /*cLetra*/,/*cTexto*/, aAltRGW3, aPos, aAltRGW3, nModelo, /*nColMens*/,/*cMensagem*/, /*cTudoOk*/,oPnl3,lF3,lMemoria,lColumn, caTela,lNoFolder, lProperty)
	aTELA:=aClone(aXTELA)
	aGETS:=aClone(aXGETS)	
	oPnl3:Show()
	ACTIVATE MSDIALOG oDlg3 CENTERED ON INIT EnchoiceBar(oDlg3, {||IIF(Obrigatorio(oEnch3:aGets,oEnch3:aTela) .and. GPEM601TOk(nFolder,lNovo),IIF(GPEM601GRV(aCpoRGW3,nOpcX,nFolder,lNovo),nOpcao:=1,{||nOpcao:=0,oDlg3:End()}),nOpcao:=0)},{||oDlg3:End()},,aButtons) // Botão Cancelar
Elseif nFolder==4
	RegToMemory(aHom[4],lNovo,lPdr)
	For nX := 1 to Len(aPadraoRGX)
		M->&(aPadraoRGX[nX,1]):= aPadraoRGX[Ascan(aPadraoRGX,{|x|x[1]==aPadraoRGX[nX,1]}),2]
	Next
	oEnch4 := MsMGet():New(aHom[4], nReg, nOpcX, /*aCRA*/, /*cLetra*/,/*cTexto*/, aAltRGX , aPos, aAltRGX , nModelo, /*nColMens*/,/*cMensagem*/, /*cTudoOk*/,oPnl4,lF3,lMemoria,lColumn, caTela,lNoFolder, lProperty)
	aTELA:=aClone(aXTELA)
	aGETS:=aClone(aXGETS)	
	oPnl4:Show()
	ACTIVATE MSDIALOG oDlg4 CENTERED ON INIT EnchoiceBar(oDlg4, {||Iif(Obrigatorio(oEnch4:aGets,oEnch4:aTela) .and. GPEM601TOk(nFolder,lNovo),IIF(GPEM601GRV(aCpoRGX ,nOpcX,nFolder,lNovo),nOpcao:=1,{||nOpcao:=0,oDlg4:End()}),nOpcao:=0)},{||oDlg4:End()},,aButtons) // Botão Cancelar
Elseif nFolder==5
	RegToMemory(aHom[5],lNovo,lPdr)
	For nX := 1 to Len(aPadraoRGZ)
		M->&(aPadraoRGZ[nX,1]):= aPadraoRGZ[Ascan(aPadraoRGZ,{|x|x[1]==aPadraoRGZ[nX,1]}),2]
	Next
	oEnch5 := MsMGet():New(aHom[5], nReg, nOpcX, /*aCRA*/, /*cLetra*/,/*cTexto*/, aAltRGZ , aPos, aAltRGZ , nModelo, /*nColMens*/,/*cMensagem*/, /*cTudoOk*/,oPnl5,lF3,lMemoria,lColumn, caTela,lNoFolder, lProperty)
	aTELA:=aClone(aXTELA)
	aGETS:=aClone(aXGETS)	
	oPnl5:Show()
	ACTIVATE MSDIALOG oDlg5 CENTERED ON INIT EnchoiceBar(oDlg5, {||Iif(Obrigatorio(oEnch5:aGets,oEnch5:aTela) .and. GPEM601TOk(nFolder,lNovo),IIF(GPEM601GRV(aCpoRGZ ,nOpcX,nFolder,lNovo),nOpcao:=1,{||nOpcao:=0,oDlg5:End()}),nOpcao:=0)},{||oDlg5:End()},,aButtons) // Botão Cancelar
Elseif nFolder==6
	RegToMemory(aHom[6],lNovo,lPdr) 
	For nX := 1 to Len(aPadraoRGY)
		M->&(aPadraoRGY[nX,1]):= aPadraoRGY[Ascan(aPadraoRGY,{|x|x[1]==aPadraoRGY[nX,1]}),2]
	Next
	oEnch6 := MsMGet():New(aHom[6], nReg, nOpcX, /*aCRA*/, /*cLetra*/,/*cTexto*/, aAltRGY , aPos, aAltRGY , nModelo, /*nColMens*/,/*cMensagem*/, /*GPEM601TOk()*/,oPnl6,lF3,lMemoria,lColumn, caTela,lNoFolder, lProperty)
	oPnl6:Show()
	ACTIVATE MSDIALOG oDlg6 CENTERED ON INIT EnchoiceBar(oDlg6, {||Iif(Obrigatorio(oEnch6:aGets,oEnch6:aTela) .and. GPEM601TOk(nFolder,lNovo),IIF(GPEM601GRV(aCpoRGY ,nOpcX,nFolder,lNovo),nOpcao:=1,{||nOpcao:=0,oDlg6:End()}),nOpcao:=0)},{||oDlg6:End()},,aButtons) // Botão Cancelar
Endif 

If nOpcao==0
	&(aHom[nFolder])->(MsUnLock())
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601GRV ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de Gravação Alteração/Inclusão Homolognet	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601GRV()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601GRV(aCpos,nOpcX,nFolder,lNovo)
Local aArea 	:= GetArea()
Local nX		:= 0
Local aAlterTab	:= {}

If nFolder == 2
	aAlterTab := aClone( aAltRGW2 )
Elseif nFolder == 3
	aAlterTab := aClone( aAltRGW3 )
Elseif nFolder == 4
	aAlterTab := aClone( aAltRGX )
Elseif nFolder == 5 
	aAlterTab := aClone( aAltRGZ )
Elseif nFolder == 6
	aAlterTab := aClone( aAltRGY )
Endif

BEGIN TRANSACTION
	RecLock( aHom[nFolder], lNovo )

	If nFolder <= 3
		If lNovo
			For nX:= 1 to Len(aPadraoRGW)
				RGW->&(aPadraoRGW[nX,1]) := aPadraoRGW[nX,2]
			Next
			RGW->RGW_ALT	:=	"2"
			RGW->RGW_TPREG	:=	If(nFolder==2,"1","2")	
		Endif
	Elseif nFolder == 4
		If lNovo
			For nX:= 1 to Len(aPadraoRGX)
				RGX->&(aPadraoRGX[nX,1]) := aPadraoRGX[nX,2]
			Next	
			RGX->RGX_ALT	:=	"2"
		Endif
	Elseif nFolder == 5
		If lNovo
			For nX:= 1 to Len(aPadraoRGZ)
				RGZ->&(aPadraoRGZ[nX,1]) := aPadraoRGZ[nX,2]
			Next	
			RGZ->RGZ_ALT	:=	"2"
		Endif
	Elseif nFolder == 6
		If lNovo
			For nX:= 1 to Len(aPadraoRGY)
				RGY->&(aPadraoRGY[nX,1]) := aPadraoRGY[nX,2]
			Next	
			RGY->RGY_ALT	:=	"2"
		Endif
	Endif	

	For nX := 1 to Len( aAlterTab )
	   If nFolder <= 3
			RGW->&(aAlterTab[nX]) := M->&(aAlterTab[nX])
			If !lNovo
				RGW->RGW_ALT	:=	"3"
			Endif	
		Elseif nFolder==4
			RGX->&(aAlterTab[nX]) := M->&(aAlterTab[nX])
			If !lNovo
				RGX->RGX_ALT	:=	"3"
			Endif	
		Elseif nFolder==5
			RGZ->&(aAlterTab[nX]) := M->&(aAlterTab[nX])
			If !lNovo
				RGZ->RGZ_ALT	:=	"3"
			Endif	
		Elseif nFolder==6
			RGY->&(aAlterTab[nX]) := M->&(aAlterTab[nX])
			If !lNovo
				RGY->RGY_ALT	:=	"3"
			Endif	
		Endif
	Next nX
	&(aHom[nFolder])->(MsUnLock())
END TRANSACTION

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601DEL ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função de Exclusão dos dados de Tabelas Homolognet	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601DEL()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL 											           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION GPEM601DEL(nFolder,nReg,nOpcX,aAlt01,lNovo,lPdr)
Local lRet		:= .F.
Local aExcMAT	:= { "", "", "RGW_MAT"   , "RGX_MAT"   , "RGZ_MAT"   , "RGY_MAT"	}
Local aExcHOM	:= { "", "", "RGW_HOMOL" , "RGX_HOMOL" , "RGZ_HOMOL" , "RGY_HOMOL"	}
Local aExcTPR	:= { "", "", "RGW_TPRESC", "RGX_TPRESC", "RGZ_TPRESC", "RGY_TPRESC"}
Local nX
Local cFilCpo, cMat, dHom, cTPR, cFilAlias
Local aAreaTRB	:= TRB->(GetArea())
Default nFolder	:= 0
Default lNovo	:= .F.

If nFolder=0
	If APMSGNOYES(STR0022+TRB->RA_MAT+STR0023) //"Confirma a exclusão dos registros do Homolognet para a Matricula[" //"]?"
		For nX := 3 to 6
			If &(aHom[nX])->(DbSeek(xFilial(aHom[nX],TRB->RA_FILIAL)+TRB->RA_MAT+'1'+DTOS(TRB->RG_DATAHOM)))
				cFilCpo		:= aHom[nX]+"->"+PrefixoCpo(aHom[nX])+"_FILIAL" 
				cMat		:= aHom[nX]+"->"+aExcMAT[nX]
				dHom		:= aHom[nX]+"->"+aExcHOM[nX]
				cTPR		:= aHom[nX]+"->"+aExcTPR[nX]
				cFilAlias	:= &cFilCpo	
				While !&(aHom[nX])->(Eof()) .and. ;
						(aHom[nX])->(&cFilCpo	) == cFilAlias 			.AND. ;
						(aHom[nX])->(&cMat		) == TRB->RA_MAT 		.AND. ;
						(aHom[nX])->(&dHom		) == TRB->RG_DATAHOM 	.AND. ;
						(aHom[nX])->(&cTPR		) == '1'
					RecLock(aHom[nX],lNovo)
					&(aHom[nX])->(DbDelete())
					&(aHom[nX])->(MsUnLock())
					&(aHom[nX])->(DbSkip())
				Enddo
			Endif
		Next
		RecLock("TRB",lNovo)
		TRB->(DbDelete())
		TRB->(MsUnLock())
		RestArea(aAreaTRB)
		TRB->(DBGOTOP())
	Endif
Else
	If APMSGNOYES(STR0024)//"Confirma a exclusão?"
		RecLock(aHom[nFolder],lNovo)
		&(aHom[nFolder])->(DbDelete())
		&(aHom[nFolder])->(MsUnLock())
		If(nFolder<=3,Eval( bFiltraRGW ),If(nFolder==4,Eval( bFiltraRGX ),If(nFolder==5,Eval( bFiltraRGZ ),Eval( bFiltraRGY ))))
		lRet:=.T.
	Endif
Endif	

Return( lRet )
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MenuDef  ³ Autor ³ Wagner Montenegro   ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados		  ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function MenuDef() 
Local aRotina := {	{ STR0025, "GPEM601PSQ()"						,0,1,,.F.},;	// "Pesquisa"
					{ STR0026, "GPEM601MAN('TRB',TRB->(Recno()),4)"	,0,4,,.F.},;	// "Manutenção"
					{ STR0027, "GPEM601MAN('TRB',TRB->(Recno()),2)"	,0,2,,.F.},;	// "Visualização"
					{ STR0028, "GPEM601Del()"						,0,4,,.F.},;	// "Exclusão"
					{ STR0029, "GPEM601LGD('TRB',TRB->(Recno()))"  	,0,3,,.F.}	}	// "Legenda"
Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ GPEM601LGD ³ Autor ³ Wagner Montenegro	³ Data ³ 30.10.2010	³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±     
±±³Descri‡…o ³ Exibe a legenda Homolognet                   			    ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum       											   	³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ GPEM601LGD()												  	³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Brasil                   					   				³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEM601LGD(cAlias, nReg)
Local aLegenda	:= {	{"BR_VERDE"		, STR0030	},;		// 01 - "XML não gerado"
						{"BR_VERMELHO"	, STR0031	} }		// 02 - "XML Gerado"

Local uRetorno	:= .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { 'EMPTY(RGW_NUMID)' , aLegenda[1][1] } )
	Aadd(uRetorno, { '!EMPTY(RGW_NUMID)', aLegenda[2][1] } )
Else
	BrwLegenda(STR0001,STR0029, aLegenda) //"Homolognet", "Legenda"
Endif  

Return uRetorno
					
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601RGY ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação usada tambem na clausula VALID no SX3             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601RGY()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION GPEM601RGY(cFilRGY,cMat,cTpResc,dHomol,cCodDescto,cTpReg)
Local aAreaAtu	:= GetArea()
Local aAreaSRV	:= SRV->(GetArea())
Local aAreaRGY	:= RGY->(GetArea())
Local lRet		:= .T.
Local nRegRGY

Default cCodDescto := ""

If cTpReg=="2"
	nRegRGY:=RGY->(Recno())  
	GPEM601V04(M->RGY_TPREG,4,M->RGY_CODIGO)
	RGY->(DbSetOrder(1))
	SRV->(DbSetOrder(1))
	If RGY->( DbSeek( xFilial("RGY",TRB->RA_FILIAL)+cMat+cTpResc+DTOS(dHomol)+cCodDescto ) )
		If !lNovo2 .AND. RGY->(Recno())<>nRegRGY .or. lNovo2
			lRet:=.F.
			MsgAlert(STR0032)//"Registro de Desconto já informado!"
		Endif
	Else
		If SRV->(DbSeek(xFilial("SRV",TRB->RA_FILIAL)+cCodDescto))
	      If SRV->RV_TIPOCOD <> '2'
	         lRet:=.F.
	         MsgAlert(STR0033)//"Este código não corresponde a Desconto!"
	      Endif
	   Endif   
	Endif
Else
	// Inclusao de novos descontos - SEMPRE Verificar as funcoes GPEM601RGY; GPEM601V04 e Registro8 do fonte GPEM602
	If !(cCodDescto $ "A01/A02/A03/A04/A05/A06/A07/A08/A09/A10/A11/A12/A13/A14/A15")
		lRet	:=	.F.
		MsgAlert(STR0034)//"Registro não encontrado!"
	Else
		nRegRGY:=RGY->(Recno()) 
		RGY->(DbSetOrder(1))
		If RGY->( DbSeek( xFilial("RGY",TRB->RA_FILIAL)+cMat+cTpResc+DTOS(dHomol)+cCodDescto ) )
			If !lNovo2 .AND. RGY->(Recno())<>nRegRGY .or. lNovo2
				lRet:=.F.
				MsgAlert(STR0032)//"Registro de Desconto já informado!"
			Endif
		Endif
	Endif
Endif

RestArea(aAreaSRV)		
RestArea(aAreaRGY)
RestArea(aAreaAtu)

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601RGZ ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação usada tambem na clausula VALID no SX3             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601RGZ()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601RGZ(cFilRGZ,cMat,cTpResc,dHomol,cMotivo,dMvto)
Local aAreaAtu	:= GetArea()
Local aAreaRGZ	:= RGZ->(GetArea())
Local lRet		:= .T.

// Inclusao de novos afastamentos - Q7 e Z20
If AllTrim(cMotivo) $ "M/N1/N2/O1/O2/O3/P1/P2/P3/Q1/Q2/Q3/Q4/Q5/Q6/Q7/R/S2/S3/U1/U3/W/X1/X2/X3/Y/Z1/Z2/Z3/Z4/Z6/Z7/Z8/Z9/Z10/Z11/Z12/Z13/Z14/Z15/Z16/Z17/Z18/Z19/Z20"
	If RGZ->(DbSeek(  xFilial("RGX",TRB->RA_FILIAL)+cMat+cTpResc+Dtos(dHomol)+cMotivo+Dtos(dMvto) ))
   		lRet := .F.
		MsgAlert( STR0035 )		// "O Código de Movimentação informado já existe para esta data!"
	Endif   
Else
	lRet := .F.
	MsgAlert( STR0036 )			// "Código de Movimentação não encontrado!"
Endif

RestArea(aAreaRGZ)
RestArea(aAreaAtu)

//"M   - Mudança de regime estatutário"
//"N1  - Transf. empregado p/ outro estabelecimento da mesma empresa"
//"N2  - Transf. empregado p/ outra empresa que tenha assumido os encargos trab., sem que tenha havido rescisão de contrato de trabalho"
//"O1  - Afastamento temporário por motivo de acidente do trabalho, por período superior a 15 dias"
//"O2  - Novo afastamento temporário em decorrência do mesmo acidente do trabalho"
//"O3  - Afastamento temporário por motivo de acidente do trabalho, por período igual ou inferior a 15 dias"
//"P1  - Afastamento temporário por motivo de doença, por período superior a 15 dias"
//"P2  - Novo afastamento temporário em decorrência da mesma doença, dentro de 60 dias contados da cessação do afastamento anterior"
//"P3  - Afastamento temporário por motivo de doença, por período igual ou inferior a 15 dias"
//"Q1  - Afastamento temporário por motivo de licença-maternidade (120 dias)"
//"Q2  - Prorrogação do afastamento temporário por motivo de licença-maternidade"
//"Q3  - Afastamento temporário por motivo de aborto não criminoso"
//"Q4  - Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança até 1 (um) ano de idade (120 dias)"
//"Q5  - Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança a partir de 1 (um) ano até 4 (quatro) anos de idade (60 dias)"
//"Q6  - Afastamento temporário por motivo de licença-maternidade decorrente de adoção ou guarda judicial de criança a partir de 4 (quatro) anos até 8 (oito) anos de idade (30 dias)"
//"Q7  - Prorrogação da duração da licença-maternidade - Programa Empresa Cidadã - Lei no. 11.770/2008"
//"R   - Afastamento temporário para prestar serviço militar"
//"S2  - Falecimento"
//"S3  - Falecimento motivado por acidente de trabalho"
//"U1  - Aposentadoria por tempo de contribuição ou idade sem continuidade de vínculo empregatício"
//"U3  - Aposentadoria por invalidez"
//"W   - Afastamento temporário para exercício de mandato sindical"
//"X1  - Licença com percepção de salário"
//"X2  - Licença sem percepção de salário"
//"X3  - Afastamento por suspensão do contrato de trabalho prevista no art. 476-A da CLT"
//"Y   - Outros motivos de afastamento temporário"
//"Z1  - Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q1"
//"Z2  - Retorno de afastamento temporário por motivo de acidente do trabalho, por período superior a 15 dias, informado pela movimentação O1"
//"Z3  - Retorno de novo afastamento temporário em decorrência do mesmo acidente do trabalho, informado pela movimentação O2"
//"Z4  - Retorno do afastamento temporário para prestar serviço militar obrigatório, informado pela movimentação R"
//"Z6  - Retorno de afastamento temporário por motivo de acidente do trabalho, por período igual ou inferior a 15 dias, informado pela movimentação O3"
//"Z7  - Retorno de afastamento temporário por motivo de doença, por período superior a 15 dias, informado pela movimentação P1"
//"Z8  - Retorno de novo afastamento temporário em decorrência da mesma doença, dentro de 60 dias contados da cessação do afastamento anterior, informado pela movimentação P2"
//"Z9  - Retorno de licença com percepção de salário, informado pela movimentação X1"
//"Z10 - Retorno de licença sem percepção de salário, informado pela movimentação X2"
//"Z11 - Retorno da aposentadoria por invalidez, informado pela movimentação U3"
//"Z12 - Retorno do afastamento temporário para exercício de mandato sindical, informado pela movimentação W"
//"Z13 - Retorno do afastamento temporário por motivo de aborto não criminoso, informado pela movimentação Q3"
//"Z14 - Retorno da prorrogação do afastamento temporário por motivo de licençamaternidade, informado pela movimentação Q2"
//"Z15 - Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q4"
//"Z16 - Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q5"
//"Z17 - Retorno de afastamento temporário por motivo de licença-maternidade, informado pela movimentação Q6"
//"Z18 - Retorno de afastamento temporário por motivo de doença, por período igual ou inferior a 15 dias, informado pela movimentação P3"
//"Z19 - Retorno do afastamento por suspensão do contrato de trabalho prevista no art. 476-A da CLT, informado pela movimentação X3"
//"Z20 - Retorno de afastamento temporário por motivo de licença-maternidade (Programa Empresa Cidadã) - Q7"

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601V01 ³ Autor ³ Wagner Montenegro   ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação usada tambem na clausula VALID no SX3              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601V01()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION GPEM601V01()
Local lRet := .F.

If M->RGX_TPREG == "1" .and. !(M->RGX_CODRUB $ "003/004/012/013/014/015/016/018/019/035") .or. M->RGX_TPREG=="2"
	lRet := .T.
Endif

Return( lRet )
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601V02 ³ Autor ³ Wagner Montenegro  ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação usada tambem na clausula VALID no SX3             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601V02(                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  												       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION GPEM601V02()
Local lRet := .F.

IF M->RGX_TPREG == '1' .AND. M->RGX_CODRUB $ '004/012/013/014/015/016/018/019'
	lRet := .T.
Endif

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601V03 ³ Autor ³ Wagner Montenegro   ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação usada tambem na clausula VALID no SX3              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601V03()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  												        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
FUNCTION GPEM601V03()
Local lRet := .F.

IF M->RGX_TPREG == '1' .AND. M->RGX_CODRUB $ '004/012/015/016/035' .OR. M->RGX_TPREG=='1' .AND. M->RGX_CODRUB=='005' .AND. M->RGX_TPSAL=='1'
	lRet := .T.
ENDIF

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601V04 ³ Autor ³ Wagner Montenegro   ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação usada tambem na clausula VALID no SX3              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601V04()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601V04(cOpc,nModo,cBusca,nFolder)
Local aArea	:= GetArea()
Local aStru	:= {}
Local cArqb
Local cIndb
Local aSit
Local nX
Local lRet	:= .T.

Default nModo	:= 0
Default cOpc	:= ""
Default cBusca	:= ""   
Default nFolder	:= 0

If FUNNAME()=="GPEA040" .or. FUNNAME()=="GPEA120"
	If Select("RCC")>0
		RCC->(DbCloseArea())
	Endif
Endif

If cOpc=="2" .and. nModo==0 .or. cOpc=="1" .and. nModo==5

	If nFolder == 4
		oEnch4:OBOX:CARGO[5]:CF3:='S20'
	Elseif nFolder == 6
		oEnch6:OBOX:CARGO[2]:CF3:='S20'
	Endif

	If Select("RCC")>0
		RCC->(DbCloseArea())
	Endif

	aAdd(aStru,{"RCC_FILIAL","C",FWGETTAMFILIAL,00})
	aAdd(aStru,{"RCC_CODIGO","C",004,00})
	aAdd(aStru,{"RCC_FIL"	,"C",002,00})
	aAdd(aStru,{"RCC_CHAVE" ,"C",006,00})
	aAdd(aStru,{"RCC_SEQUEN","C",003,00})
	aAdd(aStru,{"RCC_CONTEU","C",250,00})

	cArqb := CriaTrab(aStru,.F.)
	If File(cArqb+".dbf")
		Inkey(2)
		cArqb := CriaTrab(aStru,.F.)
	EndIf

	dbCreate (cArqb,aStru)
	dbUseArea(.T.,,cArqb,"RCC",.T.)
	cIndb := CriaTrab(NIL,.F.)
	IndRegua("RCC",cIndb,"RCC_FILIAL+RCC_CODIGO+RCC_FIL+RCC_CHAVE+RCC_SEQUEN")

	// Inclusao de novos descontos - A14 e A15 - SEMPRE Verificar as funcoes GPEM601RGY; GPEM601V04 e a Registro8 do fonte GPEM602
	aSit:={	{"xFilial('RCC')","S020","","","001","A01Adiantamento Salarial                                 "},;
			{"xFilial('RCC')","S020","","","002","A02Adiantamento 13º Salário                              "},;
			{"xFilial('RCC')","S020","","","003","A03Faltas injust. no mês/rescisão acresc. do DSR corresp."},;  
			{"xFilial('RCC')","S020","","","004","A04Valor total Gasto com Vale Transporte                 "},;
			{"xFilial('RCC')","S020","","","005","A05Desconto Vale Alimentação                             "},;
			{"xFilial('RCC')","S020","","","006","A06Reembolso de Vale Transporte                          "},;
			{"xFilial('RCC')","S020","","","007","A07Reembolso de Vale Alimentação                         "},;
			{"xFilial('RCC')","S020","","","008","A08Saldo devedor de empréstimo consignado                "},;
			{"xFilial('RCC')","S020","","","009","A09Indenização Art 480 CLT                               "},;  
			{"xFilial('RCC')","S020","","","010","A10Contribuições para previdência privada                "},;
			{"xFilial('RCC')","S020","","","011","A11Contribuições para FAPI                               "},;
			{"xFilial('RCC')","S020","","","012","A12Outras deduções para base de cálculo IRRF             "},;
			{"xFilial('RCC')","S020","","","013","A13Contribuição sindical laboral Art 580 CLT             "},;
			{"xFilial('RCC')","S020","","","014","A14Compensação Dias Salário Férias Mês Afastamento		"},;
			{"xFilial('RCC')","S020","","","015","A15Complementação IRRF Rendimento Mês Quitação			"};
			}

	For nX := 1 to Len(aSit)
		Reclock("RCC",.T.)
		RCC->RCC_FILIAL:=	xFilial('RCC')
		RCC->RCC_CODIGO:=	aSit[nx,2]
		RCC->RCC_FIL   :=	aSit[nx,3]
		RCC->RCC_CHAVE :=	aSit[nx,4]
		RCC->RCC_SEQUEN:=	aSit[nx,5]
		RCC->RCC_CONTEU:= aSit[nx,6]
		RCC->(MsUnlock())
	Next	
	RCC->(DbGoTop())
Elseif cOpc=="2" .and. nModo==1 .or. cOpc=="1" .and. nModo==6
	If nFolder==4
		oEnch4:OBOX:CARGO[5]:CF3:='S20'
	Elseif nFolder==6
		oEnch6:OBOX:CARGO[2]:CF3:='S20'	
	Endif
	If !(cBusca $ "A01/A02/A03/A04/A05/A06/A07/A08/A09/A10/A11/A12/A13/A14/A15")
		lRet	:=	.F.
		MsgAlert(STR0034)//"Registro não encontrado!"
	Endif
Elseif cOpc=="2" .and. nModo==3
	If nFolder==4
		oEnch4:OBOX:CARGO[5]:CF3:='SRV'
	Elseif nFolder==6
		oEnch6:OBOX:CARGO[2]:CF3:='SRV'		
	Endif
Elseif cOpc=="2" .and. nModo==4  .or. cOpc=="2" .and. nModo==5
	If nFolder==4
		oEnch4:OBOX:CARGO[5]:CF3:='SRV'
	Elseif nFolder==6
		oEnch6:OBOX:CARGO[2]:CF3:='SRV'		
	Endif
	If !SRV->(DbSeek(xFilial("SRV")+cBusca))
	   lRet:=.F.
	   MsgAlert(STR0037) //"Código de Rubrica não localizado no Cadastro de Verbas!"
	Endif
Elseif cOpc=="1" .and. nModo<>0 .and. nModo<>5
	If nFolder==4
		oEnch4:OBOX:CARGO[5]:CF3:='S20'
	Elseif nFolder==6
		oEnch6:OBOX:CARGO[2]:CF3:='S20'		
	Endif
	If Select("RCC")>0
		RCC->(DbCloseArea())
	Endif
	DbSelectArea("RCC")
Endif

RestArea( aArea )
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM601PSQ ³ Autor ³ Wagner Montenegro   ³ Data ³ 30/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função para pesquisa no TRB						            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM601PSQ()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ BRASIL  													    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM601PSQ()
Local cFilMat	:= Space(Len(TRB->RA_FILIAL))
Local cMat		:= Space(Len(TRB->RA_MAT))
Local nRecOld	:= TRB->(Recno())
Local cBOk		:= 0
Local oDlgPsq, oGrpPsq//, oBuscaOk, oBuscaX
Local aAdvSize		:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aInfoAdvSize	:= {}
Local bSet15        := {}
Local bSet24		:= {}

aAdvSize        := MsAdvSize(,.T.,370)
aInfoAdvSize    := { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )
aObjSize    := MsObjSize( aInfoAdvSize , aObjCoords )

DEFINE MSDIALOG oDlgPsq FROM  aAdvSize[7],0 TO aAdvSize[6]*0.40,aAdvSize[5] TITLE STR0025 PIXEL//"Pesquisa"
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGrpPsq TO ( aObjSize[1,3] ),(( aObjSize[1,4])*0.18 ) LABEL TitSX3("RA_FILIAL")[1]	 OF oDlgPsq PIXEL		// "Filial:"
	@ aObjSize[1,1] , (( aObjSize[1,4])*0.185 ) GROUP oGrpPsq TO aObjSize[1,3] ,aObjSize[1,4] LABEL TitSX3("RA_MAT")[1] OF oDlgPsq PIXEL		// "Matrícula:"
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,2]) * 2.5) GET cFilMat	SIZE 030,10 OF oDlgPsq PIXEL 
	@ ((aObjSize[1,1]) +10) , ((aObjSize[1,4]) * 0.2) GET cMat 	SIZE 60,10 OF oDlgPsq  PIXEL 
	//oBuscaOk  := SButton():New(07,200,01,{||If(!Empty(cFilMat) .and. !Empty(cMat),If(TRB->(DBSEEK(cFilMat+cMat)),oDlgPsq:End(),MsgAlert(STR0034)),MsgAlert(STR0038))},oDlgPsq,.T.,STR0039) //"Registro não encontrado!" //"Informe a Filial+Matricula!" //"Buscar"
	//oBuscaX   := SButton():New(22,200,02,{||TRB->(DbGoTo(nRecOld)),oDlgPsq:End()},oDlgPsq,.T.,STR0040		) //"Cancelar"
	bSet15 := {|| If(!Empty(cFilMat) .and. !Empty(cMat),If(TRB->(DBSEEK(cFilMat+cMat)),oDlgPsq:End(),MsgAlert(STR0034)),MsgAlert(STR0038))}
	bSet24 := {|| TRB->(DbGoTo(nRecOld)),oDlgPsq:End()}
ACTIVATE MSDIALOG oDlgPsq ON INIT EnchoiceBar(oDlgPsq, bSet15, bSet24)CENTERED

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ lEditColDB ³ Autor ³ Luis Ricardo Cinalli ³ Data ³ 08/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao desta funcao estatica com o mesmo nome da funcao		 ³±±
±±³			 ³ padrao relacionada a BrGetDDB para impedir a digitacao direta ³±± 
±±³			 ³ na celula da grid e gerar ERROR.LOG. Esta ocorrencia eh devido³±±
±±³			 ³ ao fato desta rotina ter sido escrita diferente do padrao de	 ³±±
±±³			 ³ enchoice e acols. OBSERVACAO IMPORTANTE: NAO DEVE SER APAGADA.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function lEditColDB()
Return NIL
