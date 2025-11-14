#INCLUDE "PROTHEUS.CH"
#INCLUDE "TPLPCL10.CH"

Static aEncerrantes := {}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TPLPCL10  º Autor ³ Vendas Cliente º Data ³  21/02/13      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro da Substituição da Placa Eletrônica               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TPLPCL10

Local lMvLjPdvPa	:= FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2]
Local lRet			:= .T.
Local cRetEcf		:= ""

Private aRotina	:= MenuDef()
Private cCadastro	:= STR0001    //"Substituição da Placa Eletrônica"
 
//Validacao a Autorizacao de Uso de Template
CHKTEMPLATE("PCL")

If !lMvLjPdvPa
	MsgStop(STR0002) //"Esta rotina está acessível somente para o PDV"
	lRet := .F.	
EndIf 

If lRet
	//Retorna nRetEcf == 0 quando Reducao Z Pendente, cRetEcf contem data do ECF
	If IFStatus( nHdlECF, '19', @cRetEcf ) == 0
		MsgAlert(STR0011) //"Verifique o ECF. A Redução Z está pendente, não será permitido o acesso a rotina"
		lRet := .F.
	EndIf
	
	If lRet
	
		//Deve finalizar todos os abastes pendentes ao acessar a rotina - Exigência Ato Cotepe
		If MsgYesNo( STR0003 + STR0004 + STR0005) //"Atenção! "," Todos os Abastecimentos Pendentes serão cancelados."," Deseja Continuar?"
				
			//passa parametro como falso para nao emitir o relatorio gerencial de Encerrantes
			LjMsgRun(STR0006,,{||  LjEfetVen(.F.,dDataBase) } ) //"Efetivando Abastecimentos Pendentes..."
		Else
			lRet := .F.
		EndIf
		
		If lRet
			LjMsgRun(STR0007,,{|| aEncerrantes := T_TpPcEnRet() }) //"Carregando Encerrantes..."
		
			If aEncerrantes[1] == NIL //Não emite mensagem pois a função TpPcEnRet já faz isso 
				lRet := .F.
			EndIf
			
			If  lRet
				DbSelectArea("LEJ")
				LEJ->(DbSetOrder(1))
				mBrowse( 6, 1,22,75,"LEJ")
				LEJ->(MsUnlockAll())
			EndIf
		EndIf
	EndIf
EndIf

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Funcao    |MenuDef	³ Autor ³ Vendas Cliente        ³ Data ³28/02/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de definição do aRotina                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRotina   retorna a array com lista de aRotina             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef() 

Local aRotina:= {{ "Pesquisar"	,"AxPesqui"    , 0 , 1 , , .F.},;	//Pesquisar  
				 { "Visualizar" ,"AxVisual"    , 0 , 2 , , .T.},;	// Visualizar 
				 { "Incluir" 	,"T_TpPc10Inc" , 0 , 3 , , .T.},;		// Incluir 
				 { "Alterar" 	,"T_TpPc10Alt" , 0 , 4, 2 , .T.},;		// Alterar
				 { "Excluir" 	,"T_TpPc10Del" , 0 , 5, 1 , .T.} }		// Excluir
							
Return aRotina


/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Fun‡„o	 ³TpPc10Del³ Autor ³ Vendas Clientes		³ Data ³ 10/06/13 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de exclusao										  	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  	³±±
±±³			 ³ ExpN1 = Numero do registro 								  		³±±
±±³			 ³ ExpN2 = Opcao para deletar 								  		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  		³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPc10Del(cAlias,nReg,nOpc)

ALTERA := .F.
INCLUI := .F.

MsgAlert("Não é permitida a deleção de registro")
//nOpca := AxDeleta( cAlias , nReg , nOpc )
Return


/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Fun‡„o	 ³TpPc10Inc³ Autor ³ Vendas Clientes		³ Data ³ 10/06/13 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de inclusao										  	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  	³±±
±±³			 ³ ExpN1 = Numero do registro 								 		³±±
±±³			 ³ ExpN2 = Opcao para Inclusao								  		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  		³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPc10Inc(cAlias,nReg,nOpc)
Local nOpca 

ALTERA := .F.
INCLUI := .T.

nOpca := AxInclui(cAlias,nReg,nOpc,,,,,,"T_TPGrvSit")
Return

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Fun‡„o	 ³TpPc10Alt³ Autor ³ Vendas Clientes		³ Data ³ 28/02/13 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de alteracao				 						    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  	³±±
±±³			 ³ ExpN1 = Numero do registro 								  		³±±
±±³			 ³ ExpN2 = Opcao para alteracao								  		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  		³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPc10Alt(cAlias,nReg,nOpc)

ALTERA := .T.
INCLUI := .F.

MsgAlert("Não é permitida a alteração de registro")
//nOpca := AxAltera(cAlias,nReg,nOpc)
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPcEnRetºAutor  ³Vendas CRM         º Data ³  21/02/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Captura o encerrante da bombas e põe no array para ser vali-º±±
±±ºDesc.     ³dado e utilizado para pesquisa e validação º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±º		     	³Requisito XXXVI-A	   										  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPcEnRet()
Local aRet := {}


aRet := FR271CMyCall("T_TpPclEBm",{"LEF"}) 

If AllTrim(aRet[1]) == "ERRO"
	MsgStop(STR0008,STR0009) //"Sem comunicacao com a Retaguarda, nao será possivel efetuar a manutenção","Manutenção de Bomba"
	aRet := {}
	Aadd(aRet , NIL)	 	
ElseIf Len(aRet) > 0
	aEncerrantes := aRet
Else
	MsgStop(STR0010,STR0009) //"Encerrante final da bomba não encontrado","Manutenção de Bomba"
	aRet := {}
	Aadd(aRet , NIL)
EndIf

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TpPclEBm ºAutor  ³Vendas CRM         º Data ³  21/02/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Captura o encerrante das bombas na retaguarda					 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±º		     	³Requisito XXXVI-A	   										    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPclEBm()
Local aRet	:= {}
Local aEstrutLEF := LEF->(DbStruct())
Local nX	:= 0

DbSelectArea("LEF") 
LEF->(DbSetOrder(2)) 
LEF->(DbGoTop())

While !LEF->(Eof())
	Aadd( aRet , {} )
	For nX := 1 to Len(aEstrutLEF)
		AAdd(aRet[Len(aRet)] , {aEstrutLEF[nX][1] , LEF->(&(aEstrutLEF[nX][1])) } )
	Next nX	
	LEF->(DbSkip())
EndDo

Return aRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TpPcCEnc ºAutor  ³Vendas CRM         º Data ³  21/02/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gatilho que será ativado ao escolher o bico ( LEJ_BICO ) 	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
±±º		      ³Requisito XXXVI-A	   										    	º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TpPcCEnc( cBico )
Local nX	:=	0
Local nY	:=	0
Local nZ	:=	0
Local nPosX	:=	0
Local nPosY	:=	0
Local nEncer	:=	0

DEFAULT cBico := ""

For nX:= 1 to Len(aEncerrantes)
	If (nPosX > 0) .AND. (nPosY > 0)
		Exit
	EndIf
	
	For nY := 1 to Len(aEncerrantes[nX])

		If (AllTrim(aEncerrantes[nX][nY][1]) == "LEF_BICO") .AND. (AllTrim(aEncerrantes[nX][nY][2]) == AllTrim(cBico))
			nPosX	:=	nX
		EndIf

		If nPosX > 0
			//Efetuo um outro For em aEncerrantes pois o campo LEF_ENCER pode estar posicionado antes de LEF_BICO
			//e para garantir que pegue a posição correta do encerrante
			For nZ := 1 to Len(aEncerrantes[nX])
				If (AllTrim(aEncerrantes[nX][nZ][1]) == "LEF_ENCER")
					nPosY	:=	nZ
				EndIf
			Next nZ	
		EndIf

		If (nPosX > 0) .AND. (nPosY > 0)
			Exit
		EndIf

	Next nY
Next nX

If (nPosX > 0) .AND. (nPosY > 0)
	nEncer := aEncerrantes[nPosX][nPosY][2]
	M->LEJ_ENCFIM := nEncer
Else
	nEncer := 0
EndIf

Return nEncer

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³TPGrvSit ºAutor  ³Vendas CRM         º Data ³  10/10/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a gravação do campo LEJ_SITUA							º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TPL - Postos de Combustiveis e Lubrificantes                º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TPGrvSit()
	
	//Marca o Situa com "00" para enviar a retaguarda
	If LEJ->(FieldPos("LEJ_SITUA")) > 0 .AND. Empty(AllTrim(LEJ->LEJ_SITUA))
		REPLACE	LEJ_SITUA	WITH	"00"
	EndIf

Return .T.