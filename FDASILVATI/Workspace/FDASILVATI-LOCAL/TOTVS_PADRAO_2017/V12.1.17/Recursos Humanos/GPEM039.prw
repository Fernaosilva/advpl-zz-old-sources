#Include 'Protheus.ch'
#Include 'GPEM039.ch'

/*/{Protheus.doc} GPEM039
Programa responsável por executar os eventos:
[x] S-1295 - Solicitação de Totalização para Pagamento em Contingência
[-] S-1298 - Reabertura dos Eventos Periódicos
[X] S-1299 - Fechamento dos Eventos Periódicos

@Return	Nil

@Author   Marcos.Coutinho
@Since    12/10/2017 
@Version  1.0 
@Type     Function

@History 12/10/2017 | Marcos Coutinho      | DRHESOCP-1388  | Geração do programa para geração do evento S-1295  e S-1299.
@History 18/10/2017 | Marcos Coutinho      | DRHESOCP-1595  | Ajustes necessários para não exibir o evento S-1298. Criando automação da rotina
@History 19/10/2017 | Marcos Coutinho      | DRHESOCP-1595  | Retirando variavel problematica
/*/

//Integração com o TAF
Static lIntTaf 		:= ((SuperGetMv("MV_RHTAF",, .F.) == .T.) .AND. Val(SuperGetMv("MV_FASESOC",/*lHelp*/,' ')) >= 2 )

Function GPEM039()
Local aArea			:= GetArea()
Local oIndic13		:= Nil
Local cCompete		:= Space(6)
Local cNomeResp		:= Space(TamSx3('RA_NOMECMP')[1])
Local cCPFResp		:= Space(TamSx3('RA_CIC')[1] + 4)
Local cFoneResp		:= Space(TamSx3('RA_TELEFON')[1] + 4)
Local cEmailResp	:= Space(TamSx3('RA_EMAIL')[1])
Local cTitle  		:= OemToAnsi(STR0001) + "-" + OemToAnsi(STR0002) //"Eventos periódicos" - "eSocial"
Local cIndic13		:= ""
Local cAliasTRB		:= GetNextAlias()
Local nOpcA			:= 1
Local aIndic13		:= {"Nao", "Sim"}
Local aInfo			:= {}
Local aObjects		:= {}
Local aPosObj		:= {}
Local aArrayFil		:= {}
Local aCheck		:= {.F., .F., .F.} /*Caso seja criado novos itens, deve ser alimentado*/
Local aObjCheck		:= Array(Len(aCheck)) //Objetos dos eventos
Local aObjCoords	:= {}
Local oFont
Local aItens 		:= {}
Local oCheck1
Local bFecha		:= {||nOpcA := 2, oDlg:End()}
Local bOK1			:= {||Iif( fGp39TdOk1(cCompete, nRadio, cIndic13, cNomeResp, cCPFResp, cFoneResp), (fGP039Mark(nRadio, SubStr(cCompete,3,4) + SubStr(cCompete,1,2), aArrayFil, cIndic13,cAliasTRB, AllTrim(cNomeResp), AllTrim(cCPFResp), AllTrim(cFoneResp), AllTrim(cEmailResp), aItens), nOpcA := 1), Nil)}
Local oBtFiliais
Local oBtFechar
Local aTitle		:= {}
Local lInt1295 	
Local lInt1298 	
Local lInt1299 	

Private nRadio		:= 1
Private oArq1Tmp
Private cRotina		:= "GPEM039"
Private lPar06		:= .F.
Private oMark
Private oDlg                              

Private aLogs		:= {}
Private cPeriodo

Private cVersEnvio	:= ""
Private lIntegra	:= .T.


//Verifica Versão de Layout Disponível
lInt1295 	:= fVersEsoc("S1295", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersEnvio)
//lInt1298 	:= fVersEsoc("S1298", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersEnvio)
lInt1299 	:= fVersEsoc("S1299", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersEnvio)

//------------------------------------
//| Verifica se o MV_RHTAF esta ativo 
//------------------------------------
If !lIntTaf
	Help( ,, OemToAnsi(STR0004) ,,OemToAnsi(STR0003), 1, 0 ) //#"Sistema não está configurado para integração com o módulo SIGATAF, verifique o parâmetro MV_RHTAF." #"Atencao"
	Return()
EndIf

//-------------------------------------------------------------
//| Se nenhum dos eventos está compatibilizado bloqueia a tela
//-------------------------------------------------------------
if !lInt1295 /*.AND. !lInt1298*/ .AND. !lInt1299 
	Help( ,, OemToAnsi(STR0004) ,,OemToAnsi(STR0038), 1, 0 ) //#"Seu ambiente não possui os eventos S-1295, S-1298 e S-1299 compatibilizados para o layout corrente."
	Return()
Endif

//----------------------------------------
//| Geração dos Helps dos objetos em tela
//----------------------------------------
fGp39Help()

//------------------------------
//| Criação das medidas da tela 
//| Foi mantida a mesma proporção do prog GPEM034
//------------------------------------------------
aAdvSize			:= MsAdvSize( .F.,.F.,570)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 15 }
	
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize			:= MsObjSize( aInfoAdvSize , aObjCoords )

//----------------------------------
//| Criação da tela de apresentação 
//------------------------------------------------
Define MsDialog oDlg FROM 0, 0 To 380, 930 Title cTitle Pixel

//Cria o conteiner onde serão colocados os paineis
oTela1	:= FWFormContainer():New( oDlg )
cIdTel1	:= oTela1:CreateHorizontalBox( 15 )
cIdTel2	:= oTela1:CreateHorizontalBox( 23 )
cIdTel3	:= oTela1:CreateHorizontalBox( 57 )

oTela1:Activate( oDlg, .F. )

//Cria os paineis onde serao colocados os browses
oPanel1	:= oTela1:GeTPanel(cIdTel1)
oPanel2	:= oTela1:GeTPanel(cIdTel2)
oPanel3	:= oTela1:GeTPanel(cIdTel3)

//------------------
//| Primeiro Painel
//| Armazena a data de competência
//---------------------------------
@ aObjSize[1,1]*0.5, aObjSize[1,2]+2       SAY OemToAnsi(STR0006) SIZE 038,007 OF oPanel1 PIXEL //Competência (MMAAAA)
@ (aObjSize[1,1]*0.5)+8, aObjSize[1,2]+2   MSGET cCompete SIZE 010,007	OF oPanel1 PIXEL WHEN .T. PICTURE "@R 99/9999"

@ aObjSize[1,1]*0.5, aObjSize[1,2]+80      SAY OemToAnsi(STR0007) SIZE 038,007 OF oPanel1 PIXEL //"Ref. 13 Salário?"
@ (aObjSize[1,1]*0.5)+8, aObjSize[1,2]+80  MSCOMBOBOX oIndic13 VAR cIndic13 ITEMS aIndic13 SIZE 060,007 OF oPanel1 PIXEL WHEN .T.  

//-----------------
//| Segundo Painel
//| Armazena os checkbox com todos os eventos da folha
//-----------------------------------------------------
@ 0, aObjSize[1,2] GROUP oGroup TO 40,aObjSize[1,4]*0.50 LABEL OemToAnsi(STR0008) OF oPanel2  PIXEL	//"Eventos Folha de Pagamento"
oGroup:oFont:=oFont
	
//Cria itens para o RadioButton
Iif(lInt1295, Aadd(aItens, OemToAnsi(STR0009) ),"") //S-1295 - Solicitação de Totalização para Pagamento em Contingência
//Iif(lInt1298, Aadd(aItens, OemToAnsi(STR0010) ),"") //S-1298 - Reabertura dos Eventos Periódicos
Iif(lInt1299, Aadd(aItens, OemToAnsi(STR0011) ),"") //S-1299 - Fechamento dos Eventos Periódicos
	
//Cria o RadioButton
oCheck1 := TRadMenu():New ( aObjSize[1,1]*0.750, aObjSize[1,2]+005, aItens, /*4*/,oPanel2,/*6*/,/*7*/,/*8*/,/*9*/,/*10*/,/*11*/,/*12*/,250,060,/*15*/,/*16*/,/*17*/,.T.)
oCheck1:bSetGet := {|u|Iif (PCount()==0,nRadio,nRadio:=u)} 
	
//------------------
//| Terceiro Painel
//| Armazena os campos para preenchimento
//-----------------------------------------------------
@ 0, aObjSize[1,2]*0.25 GROUP oGroup TO 080,aObjSize[1,4]*0.50 LABEL OemToAnsi(STR0028) OF oPanel3  PIXEL	//"Dados do Responsável
oGroup:oFont:=oFont

@ aObjSize[1,1]*0.93, aObjSize[1,2]+5      SAY OemToAnsi(STR0029) SIZE 038,007 OF oPanel3 PIXEL //"Nome"
@ aObjSize[1,1]*0.93, aObjSize[1,2]+30   MSGET cNomeResp SIZE 150,007	OF oPanel3 PIXEL WHEN .T. PICTURE "@!"

@ aObjSize[1,1]*1.86, aObjSize[1,2]+5      SAY OemToAnsi(STR0030) SIZE 038,007 OF oPanel3 PIXEL //CPF
@ aObjSize[1,1]*1.86, aObjSize[1,2]+30   MSGET cCPFResp SIZE 050,007	OF oPanel3 PIXEL WHEN .T. PICTURE "@R 999.999.999.99"

@ aObjSize[1,1]*2.79, aObjSize[1,2]+5     SAY OemToAnsi(STR0031) SIZE 038,007 OF oPanel3 PIXEL //"Telefone"
@ aObjSize[1,1]*2.79, aObjSize[1,2]+30  MSGET cFoneResp SIZE 050,007	OF oPanel3 PIXEL WHEN .T. PICTURE "@R (99) 9999-99999"

@ aObjSize[1,1]*3.72, aObjSize[1,2]+5      SAY OemToAnsi(STR0032) SIZE 038,007 OF oPanel3 PIXEL //E-mail
@ aObjSize[1,1]*3.72, aObjSize[1,2]+30   MSGET cEmailResp SIZE 150,007	OF oPanel3 PIXEL WHEN .T. PICTURE "@!"

//-------------------
//| Ações dos botões
//| Realiza a criação das ações dos botões
//-----------------------------------------------------
oBtFiliais	:= TButton():New( aObjSize[1,1]*11.000, aObjSize[1,2]+15+300, "&" + OemToAnsi(STR0014),NIL,bOK1	, 060 , 012 , NIL , NIL , NIL , .T. )	// "Parametros"
oBtFechar	:= TButton():New( aObjSize[1,1]*11.000, aObjSize[1,2]+15+370, "&" + OemToAnsi(STR0015),NIL,bFecha , 040 , 012 , NIL , NIL , NIL , .T. )	// "Fechar" 
	
ACTIVATE MSDIALOG oDlg CENTERED 	                             

//Finaliza qualquer área ainda aberta
If Select(cAliasTRB) > 0
	DbCloseArea(cAliasTRB)
EndIf
Return

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por fazer a validação da Data de Competência informada no campo
/*/
Static Function fGp39MAno( cMesAno, nTipo )     
Local cMes
Local cAno
Local dData
Local lRet 	:= .F.
Local nTam

Default nTipo := 1

If Empty( cMesAno ) .Or. ( Len(cMesAno) <> Len(AllTrim(cMesAno)) )
	Return( .F. )
EndIf 

nTam := Len( cMesAno )

If nTipo == 1
	If nTam == 4
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero(Val(Substr( cMesAno, 3, 2)), 2)
	ElseIf nTam == 5
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero(Val(Substr( cMesAno, 4, 2)), 2)
	ElseIf nTam == 6
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero(Val(Substr( cMesAno, 3, 4)), 4)
	ElseIf nTam == 7
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero(Val(Substr( cMesAno, 4, 4)), 4)
	EndIf
ElseIf nTipo == 2
	If nTam == 4
		cAno := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cMes := StrZero(Val(Substr( cMesAno, 3, 2)), 2)
	ElseIf nTam == 5
		cAno := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cMes := StrZero(Val(Substr( cMesAno, 4, 2)), 2)
	ElseIf nTam == 6
		cAno := StrZero(Val(Substr( cMesAno, 1, 4)), 4)
		cMes := StrZero(Val(Substr(cMesAno, 5, 2 )), 2)
	ElseIf nTam == 7
		cAno := StrZero(Val(Substr( cMesAno, 1, 4)), 4)
		cMes := StrZero(Val(Substr( cMesAno, 6, 2)), 2)
	EndIf
EndIf

dData := Ctod( "01/" + cMes + "/" + cAno )

If !Empty(dData) .and. dData >= Ctod( "01/01/1900" ) 
	lRet := .T.
EndIf
Return lRet

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por fazer a validação de TudOk dos parâmetros informados
/*/
Function fGp39TdOk1(cCompete, nRadio, cIndic13, cNome, cCPF, cFone)
Local aArea			:= GetArea()
Local nErro			:= 0
Local nI			:= 0
Local lRet			:= .T.

lTela := .F.   

//-------------------------------
//| Validação dos campos em tela
//| Realiza a validação se todos os campos estão preenchidos em tela
//-------------------------------------------------------------------

//-----------------------------------------
//| Consiste a Competência (forma escrita)
//-----------------------------------------
If !fGp39MAno( cCompete, 1)
	Help( ,, OemToAnsi(STR0004) ,,OemToAnsi(STR0016), 1, 0 )//"Competencia inconsistente"  
	lRet := .F.	
	nErro := 1
Endif

//---------------------------------
//| Consiste a Competência (vazia)
//---------------------------------	
If Empty(cCompete) .and. nErro = 0
	Help( ,, OemToAnsi(STR0004) ,,OemToAnsi(STR0017), 1, 0 )//#"Necessário preencher a competência."
	lRet := .F.	
	nErro += nErro
Endif

//---------------------------------
//| Consiste o Nome do trabalhador
//---------------------------------
If Empty(cNome) .and. nErro = 0
	Help( ,, OemToAnsi(STR0004) ,,OemToAnsi(STR0033), 1, 0 )//#"Necessário preencher o nome do responsável."
	lRet := .F.	
	nErro += nErro
Endif

//--------------------------------
//| Consiste o CPF do trabalhador
//--------------------------------
If Empty(cCPF) .and. nErro = 0
	Help( ,, OemToAnsi(STR0004) ,,OemToAnsi(STR0034), 1, 0 )//#"Necessário preencher o CPF do responsável."
	lRet := .F.	
	nErro += nErro
Endif

//-------------------------------------
//| Consiste o Telefone do trabalhador
//-------------------------------------
If Empty(cFone) .and. nErro = 0
	Help( " ", 1, OemToAnsi(STR0004) ,,OemToAnsi(STR0035), 1 )//#"Necessário preencher o telefone do responsável."
	lRet := .F.	
	nErro += nErro
Endif

//--------------------------------------------
//| Se encontrado algum erro, aborta processo
//--------------------------------------------
if nErro> 0
	lRet := .F.
eNDIF

RestArea(aArea)
Return(lRet)

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por fazer a criação dos dados temporários das filiais cadastradas no TAF
/*/
Static Function fCriaTmp(cAliasTRB)   

Local oMarkFil		:= Nil
Local oFilAll		:= Nil
Local cArq			:= ""
Local cQryWhere		:= ""
Local nPos			:= 0
Local aArea			:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local aAreaC1E		:= C1E->(GetArea())
Local cAliasC1E  	:= GetNextAlias()
Local oView 		:= FWViewActive()	
Local aStru   		:= {}

Local aSM0    		:= FWLoadSM0(.T.,,.T.)
Local lInverte  	:= .F.
Local lContinua		:= .T.
Local cMark			:= GetMark()
Local aLstIndices	:= {}
Private cCadastro	:= OemToAnsi(STR0023) //"Filiais"
Private aRotina		:= {}

//--------------------------------
//| Estrutura da tabela | Colunas
//--------------------------------
Aadd(aStru, {"OK"		, "C", 2						, 0})
Aadd(aStru, {"FILTAF"	, "C", TamSx3("C1E_FILTAF")[1]	, 0})
Aadd(aStru, {"NOME"  	, "C", 100						, 0})
Aadd(aStru, {"CNPJ"  	, "C", TamSx3("CTT_CEI")[1]  	, 0})
Aadd(aStru, {"DTINI" 	, "C", TamSx3("C1E_DTINI")[1]	, 0})
Aadd(aStru, {"DTFIN" 	, "C", TamSx3("C1E_DTFIN")[1]	, 0})

cArq := Criatrab(aStru, .T.)
DbUseArea(.T.,, cArq, cAliasTRB)

//------------------------------------------
//| Buscando dados Complemento Empresa (C1E)
//------------------------------------------	
#IFDEF TOP
	If !ExeInAs400()
		cQryWhere := "%C1E_ATIVO = '1'%"
		
		//Query para buscar informacoes de processos e varas		
		BeginSql alias cAliasC1E
			SELECT 
				C1E_FILTAF, C1E_NOME, C1E_DTINI, C1E_DTFIN 	, 	C1E_CODFIL 		
			FROM 
				%table:C1E% C1E									
			WHERE
				%exp:cQryWhere% AND C1E.%notDel% 												   			
		EndSql				
	EndIf
#ELSE
	cAliasC1E := "C1E"	
#ENDIF

//Posiciona no inicio do arquivo
dbSelectArea(cAliasC1E)
(cAliasC1E)->(dbGoTop())

//----------------------------------------
//| "Gravando" dados na tabela temporária
//---------------------------------------- 
While (cAliasC1E)->(!EOF())
	lContinua := .T.	
	
	//Validacao DBF
	#IFNDEF TOP
		If (cAliasC1E)->C1E_ATIVO <> "1"
			lContinua := .F.
		EndIf	
	#ENDIF
	
	//Busca CNPJ
	nPos := aScan(aSM0, {|x| alltrim(x[1] + X[2]) == AllTrim((cAliasC1E)->C1E_CODFIL/*FILTAF*/)})  

	//Alimentando a tabela 
	RecLock(cAliasTRB, .T.)
		(cAliasTRB)->FILTAF	:= (cAliasC1E)->C1E_FILTAF
		(cAliasTRB)->NOME  	:= (cAliasC1E)->C1E_NOME
		(cAliasTRB)->CNPJ 	:= IIF(nPos > 0, aSM0[nPos, 18], "")
		(cAliasTRB)->DTINI 	:= (cAliasC1E)->C1E_DTINI
		(cAliasTRB)->DTFIN 	:= (cAliasC1E)->C1E_DTFIN
	(cAliasTRB)->(MsUnlock()) 
	
	(cAliasC1E)->(dbSkip())
EndDo

//--------------------------------------------
//| Apontando para o primeiro registro válido
//--------------------------------------------
(cAliasTRB)->(dbGoTop())
		
#IFDEF TOP
	(cAliasC1E)->(DbCloseArea())
#ENDIF

RestArea(aAreaSM0)
RestArea(aAreaC1E)
RestArea(aArea)


Return()

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por realizar a checagem das filiais para carga
/*/
Static Function fGP039Mark(nRadio, cCompete, aArrayFil, cIndic13, cAliasTRB, cNome, cCPF, cFone, cEmail, aItens)
Local oSize
Local oPanel4
Local oTela2
Local oGroup
Local oFont    
Local lMArcar		:= .F.                                                                                   
Local bOK2			:= {||Iif(fGp39TdOk2(cAliasTRB), (oDlgGrid:End(), nOpcB := 1), Nil)}
Local bFecha		:= {||oDlgGrid:End()}  
Local nOpcB			:= 0
Local aButtons		:= {}
Local aStru			:= {}
Local aStruCTT		:= {}
Local nX			:= 0
Local nPosFilTaf	:= 0	
Local nPosNome		:= 0 	
Local nPosCnpj		:= 0 
Local nPosDini		:= 0 
Local nPosDfin		:= 0 
Private cRotina		:= "GPEM039"
Private oMark
Private oDlgGrid
Private aColumns	:= {}

//Tabela Auxiliar
fCriaTmp(cAliasTRB)

Dbselectarea('C1E')
aStru		    := C1E->(DBSTRUCT())
Dbselectarea('CTT')
aStruCTT		    := CTT->(DBSTRUCT())
	
nPosFilTaf	:= aScan( aStru , { |x| x[1] == "C1E_FILTAF" } )
nPosNome	:= aScan( aStru , { |x| x[1] == "C1E_NOME" } )
nPosCnpj	:= aScan( aStruCTT , { |x| x[1] == "CTT_CEI" } )
nPosDini	:= aScan( aStru , { |x| x[1] == "C1E_DTINI" } )
nPosDfin	:= aScan( aStru , { |x| x[1] == "C1E_DTFIN" } )

//--------------------------------------------------------------
//| Criando coluna Filial | Atribuindo nome | Dados estruturais 
//--------------------------------------------------------------
If nPosFilTaf > 0 			
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran( aStru[nPosFilTaf][1],"C1E_", "",1,1   ) +"}") )
	aColumns[Len(aColumns)]:SetTitle("Filial" ) 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosFilTaf][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosFilTaf][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosFilTaf][1]))
EndIf		

//--------------------------------------------------------------
//| Criando coluna Nome   | Atribuindo nome | Dados estruturais 
//--------------------------------------------------------------
If nPosNome > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStru[nPosNome][1],"C1E_", "",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Nome") 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosNome][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosNome][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosNome][1]))
EndIf	

//--------------------------------------------------------------
//| Criando coluna CNPJ   | Atribuindo nome | Dados estruturais 
//--------------------------------------------------------------
If nPosCnpj > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())	
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStruCTT[nPosCnpj][1],"CTT_CEI", "CNPJ",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Cnpj") 
	aColumns[Len(aColumns)]:SetSize(aStruCTT[nPosCnpj][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStruCTT[nPosCnpj][4])
	aColumns[Len(aColumns)]:SetPicture(  "@R 99.999.999/9999-99"   )
EndIf	

//-------------------------------------------------------------------
//| Criando coluna Data Inicio | Atribuindo nome | Dados estruturais 
//-------------------------------------------------------------------
If nPosDini > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStru[nPosDini][1],"C1E_", "",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Dt. Ini. Validade") 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosDini][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosDini][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosDini][1]))
EndIf	

//-------------------------------------------------------------------
//| Criando coluna Data Final  | Atribuindo nome | Dados estruturais 
//-------------------------------------------------------------------
If nPosDfin > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStru[nPosDfin][1],"C1E_", "",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Dt. Fin. Validade") 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosDfin][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosDfin][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosDfin][1]))
EndIf	
	

DbSelectArea(cAliasTRB)

//--------------------------
//| Realiza criação da tela 
//--------------------------
oSize := FwDefSize():New(.F.)
oSize:AddObject( "CABECALHO",(oSize:aWindSize[3]*1.1),(oSize:aWindSize[3]*0.4) , .F., .F. )
oSize:aMargins	:= { 0, 0, 0, 0 }	// Espaco ao lado dos objetos 0, entre eles 3		
oSize:lProp		:= .F.				// Proporcional             
oSize:Process()						// Dispara os calculos  

//-----------------------------
//| Criação de tela de filiais
//-----------------------------
DEFINE MSDIALOG oDlgGrid TITLE  OemToAnsi( STR0001 ) From 0,0 TO 380,930 OF oMainWnd PIXEL //STR0001

//-----------------------------
//| Criação Container de Dados
//-----------------------------
oTela2		:= FWFormContainer():New( oDlgGrid )
cIdGrid  	:= oTela2:CreateHorizontalBox( 80 )        

oTela2:Activate( oDlgGrid, .F. )

//---------------------------------------------------
//| Criação dos Paineis onde serão exibidos os dados
//---------------------------------------------------
oPanel4	:= oTela2:GeTPanel( cIdGrid )
	
@ oSize:GetDimension("CABECALHO","LININI")+1 , oSize:GetDimension("CABECALHO","COLINI")+4	GROUP oGroup TO oSize:GetDimension("CABECALHO","LINEND") * 0.090 ,oSize:GetDimension("CABECALHO","COLEND") * 0.431   LABEL OemToAnsi(STR0001) OF oDlgGrid PIXEL
oGroup:oFont:=oFont
@ oSize:GetDimension("CABECALHO","LININI")+9 , oSize:GetDimension("CABECALHO","COLINI")+6 SAY OemToAnsi(STR0024) Of oDlgGrid Pixel //"Financeiro/Faturamento"
			
oMark := FWMarkBrowse():New()
oMark:SetAlias(cAliasTrb)
oMark:SetTemporary(.T.)
oMark:SetColumns(aColumns)

//--------------------------------------
//| Aponta para qual browse sera criado
//--------------------------------------
oMark:SetOwner(oPanel4)
oMark:bAllMark := { || SetMarkAll(oMark:Mark(),lMarcar := !lMarcar,cAliasTRB ), oMark:Refresh(.T.)  }

oMark:SetFieldMark('OK')
oMark:SetMenuDef("GPEM039")
oMark:Activate()

ACTIVATE MSDIALOG oDlgGrid CENTERED ON INIT EnchoiceBar(oDlgGrid, bOK2 ,bFecha,NIL, aButtons)	                              

if nOpcB == 1      
	 aArrayFil		:= {}
	//Adiciona filiais selecionadas
	(cAliasTRB)->(dbGoTop())
	
	While (cAliasTRB)->(!EOF())
		If !Empty((cAliasTRB)->OK) 
			aAdd(aArrayFil, {Padr((cAliasTRB)->FILTAF, FWSIZEFILIAL()),(CALIASTRB)->CNPJ})
		EndIf
		(cAliasTRB)->(dbSkip())	
	EndDo 
	
	fGp39InTaf(nRadio, cCompete, aArrayFil, cIndic13, cNome, cCPF, cFone, cEmail, aItens)
	
	//Finaliza a tela
	oDlg:END()
Endif

PgsShared()

(cAliasTRB)->(dbCloseArea())
Return()

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por fazer a execução das funções de acordo com o Check marcado
/*/
Static Function fGp39InTaf(nRadio, cCompete, aArrayFil, cIndic13, cNome, cCPF, cFone, cEmail, aItens)

Local aArea	 		:= GetArea()
Local lIndic13		:= cIndic13 == "Sim" //Tipo de Folha
Local aTitle		:= {}
Local aFilInTaf		:= {}
Local cFilEnv		:= ""
Local cEvAux		:= ""
Local nX			:= 1
Local aEvAux		:= {}
Local aFilAux		:= {}
Local lRet			:= .F.

Aadd(aTitle, OemToAnsi(STR0036)) //##"Monitoramento Envio de Eventos - TAF" a

//Se existirem filiais com periodo vigente aArrayFil contera informacoes
If Len(aArrayFil) > 0

	//--------------------------------------------
	//| Lógica para definição do nRadio - DE/PARA
	//| Se aItens tiver tamanho 3, segue fluxo normal
	//| Se aItens tiver tamanho 2, faz um descobra qual evento temos, faz de-para para saber qual função executar
	//| Se aItens tiver tamanho 1, faz um descobra qual evento temos, faz de-para para saber qual função executar
	//------------------------------------------------------------------------------------------------------------
	//Monta array auxiliar
	For nX := 1 To Len( aItens )
		Aadd(aEvAux, Substr( aItens[nX], 1, 6 ))
	Next
	
	If( Len(aItens) == 2 )
		If aEvAux[1] == "S-1295" .AND. aEvAux[2] == "S-1299"
			If ( nRadio == 1 )
				nRadio := 1
			Else
				nRadio := 3
			EndIf 
		EndIf
	
	ElseIf( Len(aItens) == 1 )
		If aEvAux[1] == "S-1295"
			nRadio := 1
		ElseIf aEvAux[1] == "S-1298"
			nRadio := 2
		ElseIf aEvAux[1] == "S-1299"
			nRadio := 3
		EndIf
	EndIf

	fGp23Cons(@aFilInTaf, @aFilAux,@cFilEnv)

	//---------------------------------------------------------------------
	//| S-1295 - Solicitação de Totalização para Pagamento em Contingência
	//---------------------------------------------------------------------	
	If nRadio == 1 .and. FindFunction("fInt1295")		
		aAdd(aLogs, OemToAnsi(STR0009)) //"S-1295 - Solicitação de Totalização para Pagamento em Contingência"
		lRet := fInt1295(cCompete, cFilEnv, lIndic13, cVersEnvio, cNome, cCPF, cFone, cEmail, @aLogs, aArrayFil)
	EndIf
	
	//---------------------------------------------
	//| S-1298 - Reabertura dos Eventos Periódicos
	//---------------------------------------------
	If nRadio == 2
		aAdd(aLogs, OemToAnsi(STR0010)) //"S-1298 - Reabertura dos Eventos Periódicos"
	EndIf
	
	//---------------------------------------------
	//| S-1299 - Fechamento dos Eventos Periódicos
	//---------------------------------------------
	If nRadio == 3 .and. FindFunction("fInt1299")	
		aAdd(aLogs, OemToAnsi(STR0011)) //"S-1299 - Fechamento dos Eventos Periódicos"
		lRet := fInt1299(cCompete, cFilEnv, lIndic13, cVersEnvio, cNome, cCPF, cFone, cEmail, @aLogs, aArrayFil)
	EndIf

	//------------------------------
	//| Geração do Relatório de LOG 
	//------------------------------
	If Len(aLogs) > 0	
		fMakeLog({aLogs}, aTitle, Nil, Nil, , OemToAnsi(STR0026), "M", "P",, .F.) //"Log de Ocorrencias - Cargas TAF"
		aLogs := {}
	Endif
EndIf

RestArea(aArea)
		
Return lRet	

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por fazer a validação de TudOk da tela de seleção de filiais
/*/
Function fGp39TdOk2(cAliasTRB)
Local aArea	:= GetArea()
Local nErro	:= 0
Local nI	:= 0
Local lRet	:= .T.

//Limpa array
aArrayFil := {}     

//Adiciona filiais selecionadas
(cAliasTRB)->(dbGoTop())

While (cAliasTRB)->(!EOF())
	If !Empty((cAliasTRB)->OK) 
		aAdd(aArrayFil, Padr((cAliasTRB)->FILTAF, FWSIZEFILIAL()))
	EndIf
	(cAliasTRB)->(dbSkip())	
EndDo 
			
//Valida filiais 
If Len(aArrayFil) == 0 		
	MsgStop(OemToAnsi(STR0027)) //#"Necessário selecionar uma filial para integração com o TAF"
	lRet := .F.
EndIf

RestArea(aArea)
Return(lRet)

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por Criar os Helps utilizados nos campos TGET
/*/
Static Function fGp39Help()

Local aArea		:= GetArea()
Local cKey  	:= ""
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}

//----------------------
//| Help da Competência
//----------------------
cKey  := "PCCOMPETE"

AAdd(aHelpPor, "Insira a competência para as integrações")
AAdd(aHelpPor, "dos eventos periódicos com o SIGATAF.")
AAdd(aHelpEng, "Insira a competência para as integrações")
AAdd(aHelpEng, "dos eventos periódicos com o SIGATAF.")
AAdd(aHelpSpa, "Insira a competência para as integrações")
AAdd(aHelpSpa, "dos eventos periódicos com o SIGATAF.")

PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

//------------------------------
//| Help do Nome do Trabalhador
//------------------------------
aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
cKey		:= "PCNOMERESP"

AAdd(aHelpPor, "Insira a nome do trabalhador responsável")
AAdd(aHelpPor, "pela geração do evento.")
AAdd(aHelpEng, "Insira a nome do trabalhador responsável")
AAdd(aHelpEng, "pela geração do evento.")
AAdd(aHelpSpa, "Insira a nome do trabalhador responsável")
AAdd(aHelpSpa, "pela geração do evento.")

PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

//-----------------------------
//| Help do CPF do Responsável
//-----------------------------
aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
cKey		:= "PCCPFRESP"

AAdd(aHelpPor, "Insira o CPF do trabalhador responsável")
AAdd(aHelpPor, "pela geração do evento.")
AAdd(aHelpEng, "Insira o CPF do trabalhador responsável")
AAdd(aHelpEng, "pela geração do evento.")
AAdd(aHelpSpa, "Insira o CPF do trabalhador responsável")
AAdd(aHelpSpa, "pela geração do evento.")

PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

//----------------------------------
//| Help do Telefone do Responsável
//----------------------------------
aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
cKey		:= "PCFONERESP"

AAdd(aHelpPor, "Insira o telefone do trabalhador responsável")
AAdd(aHelpPor, "pela geração do evento.")
AAdd(aHelpEng, "Insira o telefone do trabalhador responsável")
AAdd(aHelpEng, "pela geração do evento.")
AAdd(aHelpSpa, "Insira o telefone do trabalhador responsável")
AAdd(aHelpSpa, "pela geração do evento.")

PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

//-------------------------------
//| Help do Email do Responsável
//-------------------------------
aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
cKey		:= "PCEMAILRESP"

AAdd(aHelpPor, "Insira o Email do trabalhador responsável")
AAdd(aHelpPor, "pela geração do evento.")
AAdd(aHelpEng, "Insira o Email do trabalhador responsável")
AAdd(aHelpEng, "pela geração do evento.")
AAdd(aHelpSpa, "Insira o Email do trabalhador responsável")
AAdd(aHelpSpa, "pela geração do evento.")

PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

RestArea(aArea)

Return()

/*/{Protheus.doc}
@Author   Marcos.Coutinho
@Date      06/10/2017
@Type      Static Function
Função responsável por Marcar/Desmarcar todos os itens
/*/
Static Function SetMarkAll(cMarca,lMarcar,cAliasTRB)
Local cAliasMark:=cAliasTRB
Local aAreaMark  := (cAliasMark)->( GetArea() )

dbSelectArea(cAliasMark)
(cAliasMark)->( dbGoTop() )

While !(cAliasMark)->( Eof() )
	RecLock( (cAliasMark), .F. )
	(cAliasMark)->OK := IIf( lMarcar , cMarca, '  ' )
	MsUnLock()
	(cAliasMark)->( dbSkip() )
EndDo

RestArea(aAreaMark)
Return .T.