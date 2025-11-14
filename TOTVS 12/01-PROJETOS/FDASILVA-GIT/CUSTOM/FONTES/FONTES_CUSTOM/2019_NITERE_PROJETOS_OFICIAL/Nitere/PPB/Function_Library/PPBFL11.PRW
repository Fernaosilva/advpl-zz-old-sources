#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE RDDSPED "TOPCONN"

Static __nConecta
Static lInitSped := .F.

/*

{Protheus.doc} 
F:\tmp\MOD72018.TXT"
SA2_MOD1_PPBFL11_Exporta_Cadastro FORNECEDORES

@param: 
@author: Prima - Paulo Melo
@since: 29/01/2017
@version:  P01A
@Uso: 
//------------------------------------------------------------------------------------------------------------------------------------------------------------
NOME_VENDEDOR
RAIZ_VENDOR
TIPO_FORNECEDOR
TIPO_CONTRIBUINTE
CNPJ9
CNPJ4
CNPJ2
IE
INSCR_ESTADUAL
TIPO_ESTABELECIMENTO
ENDERECO
NUMERO
COMPLEMENTO
BAIRRO
CIDADE
ESTADO
CEP
PAIS
AREA
FONE
CONTA_PASSIVO
CONTA1_ANTECIPADO
CONTATO_PRIMEIRO_NOME
CONTATO_ULTIMO_NOME
CONTATO_PHONE
CONTATO_EMAIL
NOME_BANCO
NOME_AGENCIA
NUMERO_BANCO
NUMERO_AGENCIA
NUMERO_DA_CONTA
ORG_ID
COND_PAGTO
METODO_PAGTO




campos MOD72018
A2_YXMLEML - XML E-Mail  
A2_YXMLEND - XML Endereco
A2_YXMLNRO - XML Numero  
A2_YXMLCOM - XML Complemento          
A2_YXMLRAZ - XML Raz. Social       
A2_YXMLCGC - XML CGC                  
A2_YXMLIMU - XML Insc Mun      
A2_YXMLIES - XML Insc Est             
A2_YXMLCEP - XML CEP                  

*******************************************************************************
Em 20170330 Luciano Oliveira via skype solicitou o retorno dos campos originais/ desfazer os seguintes campo:
[17:03:59] AsGa_Luciano de Oliveira: Voltar 
[17:03] Paulo Melo Prima: 

<<< A2_YXMLRAZ - XML Raz. Social       
A2_YXMLCGC - XML CGC                  
A2_YXMLIMU - XML Insc Mun      
A2_YXMLIES - XML Insc Est      
[17:04:27] AsGa_Luciano de Oliveira: A2_YXMLEND - XML Endereco
A2_YXMLNRO - XML Numero  
A2_YXMLCOM - XML Complemento 
[17:25:15] AsGa_Luciano de Oliveira: Alterou ai Paulo
[17:25:32] Paulo Melo Prima: Estamos alterando



--*/

User Function PPBFL11()

Local nRet
Local aArea									:= GetArea()
Local aSaveLines  		:= FWSaveRows()
Local aPerg									:= {}
Local aRet 									:= {}
Local aParam   					:= {}

Private aMod7Tab									:= {}
Private aCols																			:= {}
Private Arqtemp01															:= ""	
Private cResul05FIO01TEMPLATE			:= .F.						// Caso o campo seja do tipo CABEÇARIO APENAS GRAVA SEU NOME NA TABELA = .T.        NÃO GRAVAR = .F.
Private cResul06REGRAS										:= {}							// Array com regras.1Elemento = Codigo da Regra. 2.Elemento = rotulo ou label da regra a ser apresentado no cabeçario
Private cResul01Processa 							:= "1"						// Informa qual processamento sera tratado
Private cResul02FilialProcessa 	:= "00"					// Informa qual FILIAL sera tratada
Private aResul02FilialProcessa		:=  {"1-SA2-MODELO4_001"}
Private cResul03TipoProcessa 			:= Space(02)					// Informa qual TIPO 	DE MATERIAL sera tratada. Sem conteudo indica todos os tipos de materiais
Private cResul04GrupoProcessa 		:= Space(04)								// Informa qual GRUPO DE MATERIAL sera tratada. Sem conteudo indica todos os GRUPOS de materiais
Private lResul05GrupoMTR					 		:= .F.													// Informa / sinaliza se esta proecssando ORGANIZATION_CODE
Private	cSA2NomeArq
Private	cSA2MTRNomeArq
Private Arqtemp01																									:= ""	// Ira tratar o registros de materiais da filial 00-Santa Rita para compor registro MTR-MESTRE



Public cCodProduto 													:=""
Public nPaiQtd																		:= 1
Public aIXB15_COD_MATERIAIS					:= {}			// Materiais
Public aIXB16_CamposTratados				:= {}			// Campos
Public aIXB17LPP_Lista										:= {}			// LPP materiais
Public lLPPparticipa												:= .F.
Public cOFFLIST																	:= ""
Public cCODMATPART														:= ""	


MsgBox("20170322.PPBFL11. FORNECEDOR.Processo de importação sera iniciado")



/** ------------------------------------------------------------------------------------------
Open Tabela Principal
------------------------------------------------------------------------------------------ **/
/* com erro
cNomeArq	:= ""
cChave 		:= ""
cNomeArq	:= "TBAUXLO_TAB_BACEN"
Use &cNomeArq Alias "TBAUXLO_TAB_BACEN" SHARED NEW Via "TOPCONN"
DBSelectArea("TBAUXLO_TAB_BACEN")
cChave := "BCNUMBANCO+BCCDCOMPAG"
TBAUXLO_TAB_BACEN->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))
*/
//cOrdName := cNomeArq+"01"
//DbSetIndex(cOrdName)
//DbSetNickName(OrdName(1),cOrdName)
//DbSetOrder(1)
//dbGotop()

/*
TBAUXLO_TAB_BACEN:="TBAUXLO_TAB_BACEN"
DbUseArea(.T.,"TOPCONN",TBAUXLO_TAB_BACEN,"TBAUXLO_TAB_BACEN")
DBSelectArea("TBAUXLO_TAB_BACEN")
cChave := "BCNUMBANCO+BCCDCOMPAG"
TBAUXLO_TAB_BACEN->(DbCreateIndex(TBAUXLO_TAB_BACEN, cChave,{|| &cChave},.F.))
*/

 

Gera120FileTemporarios()


/////////////// CARREGA ARQUIVO TXT COM TEMPLATE   ///////////////////////////////////////
// FwMsgRun( ,{|| TXT01Importar("F:\tmp\MOD72017.TXT") }, ,"Leitura Arquivo template Ano 2017 " + substr(cUsuario,7,15) )	
FwMsgRun( ,{|| TXT01Importar("F:\tmp\MOD72018.TXT") }, ,"Leitura Arquivo template Ano 2018 " + substr(cUsuario,7,15) )	

DBSelectArea("Mod7Tab")
dbGotop()
// realiza copia de tabela para validação visual
Copy to lixo.dtc
MsgBox("Copia da tabela cAliasSG1  foi concluida")

Mod7Tab->(dbCloseArea())
Return()


/////////////////////////////////////////////////////////////////////////////////////////////////

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Gera arquivos temporarios
FwMsgRun( ,{|| FIO8A99() }, ,"Processa Arquivo Temporario " + substr(cUsuario,7,15) )	
// Processa PA/PI informados
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////




					cResul01Processa 						:= "1"
					cResul02FilialProcessa	:= "00"
					// FORNECEDORES - Processa filial 00
					FwMsgRun( ,{|| F200FilialProcessa(cResul02FilialProcessa, cResul03TipoProcessa, cResul04GrupoProcessa) }, ,"Processa Filial " + cResul02FilialProcessa + substr(cUsuario,7,15) )	

					// TRANSPORTADORA - Processa filial 00
					FwMsgRun( ,{|| F2T0FilialProcessa(cResul02FilialProcessa, cResul03TipoProcessa, cResul04GrupoProcessa) }, ,"Processa Filial " + cResul02FilialProcessa + substr(cUsuario,7,15) )	

					FwMsgRun( ,{|| F288TIPO_ESTABELECIMENTO() }, ,"Processa F288TIPO_ESTABELECIMENTO" )	
					FwMsgRun( ,{|| F289ESTADO() }, ,"Processa F289ESTADO" )	




F01ExibeResultado()


									
// Fecha tabela temporaria	
dbSelectArea("PRIFIOSA2BASE")
PRIFIOSA2BASE->(DbCloseArea())

//dbSelectArea("TBAUXLO_TAB_BACEN")
//TBAUXLO_TAB_BACEN->(DbCloseArea())


/*
dbSelectArea("cAliasMESTRESA2")
cAliasMESTRESA2->(DbCloseArea())
*/

//dbSelectArea("Arqtemp01")
//Arqtemp01->(DbCloseArea())
//fErase(Arqtemp01)

dbSelectArea("SA2")

RestArea( aArea )
FWRestRows(aSaveLines)

Return()






/*
{Protheus.doc} 

@param: cPar01A2_COD = Codigo da Filial que sera processada
@author: Prima - Paulo Melo
@since: 12/12/2016
@version:  P01A
@Uso: 


A2_TELEX
PARTICIPA =1
NAO PARTICIPA =2 


A2_RG
1 - G01
2 - G01 + MTR
3 - G01 + G02
4_  G01 + MTR + G02
--*/
Static Function F200FilialProcessa(cResul02FilialProcessa, cResul03TipoProcessa, cResul04GrupoProcessa)

Local cQUERY 			:= ""
Local nLko						:= 0
Local	cOrigem			:= ""
Local	cDestino		:= ""
Local bCampo
LOCAL nOpcA 				:= 0
Local nFields
Local cPos01ORG_NAME			:= ""
Local nLko													:= 0

cQUERY := " SELECT  SA2.R_E_C_N_O_ AS SA2RECNO  , SA2.A2_FILIAL, SA2.A2_COD  "
cQUERY := cQUERY + " FROM " + RetSqlName("SA2")+" SA2 "
cQUERY := cQUERY + " WHERE  SA2.D_E_L_E_T_  <> '*'   "
cQUERY := cQUERY + "  ORDER BY SA2.A2_FILIAL, SA2.A2_COD "
cQuery:=ChangeQuery(cQuery)
TcQuery cQuery ALIAS SA2X NEW
 
dBSelectArea('SA2')
dbGotop()
nFields := SA2->(FCount())

dBSelectArea('SA2X')
dbGotop()
While !eof()
						dbSelectArea("SA2")	
						dbGotop()
						dbGoto(SA2X->SA2RECNO)      

						If AllTrim(SA2->A2_TELEX)			<>  "1"	// PARTICIPA =1
									dBSelectArea('SA2X')
									dbSkip()
									Loop
						Endif			
						
						If UPPER(AllTrim(SA2->A2_EST)) <> "EX" .AND. 	Empty(SA2->A2_CGC)					
									dBSelectArea('SA2X')
									dbSkip()
									Loop
						Endif									
						
						
						
						
/*
						// Implementa Filtro
						If AllTrim(SA2->A2_TELEX)	<> "1"		// PARTICIPA =1
									dBSelectArea('SA2X')
									dbSkip()
									Loop
						Endif			
						If Empty(SA2->A2_CODFID)
									dBSelectArea('SA2X')
									dbSkip()
									Loop
						Endif			
*/

      // Atualiza os campos virtualizados
      F110SA2IncluiRegistro() 
							dBSelectArea('SA2X')
							dbSkip()
Enddo

dBSelectArea('SA2X')
SA2X->(DbCloseArea())
dbSelectArea("PRIFIOSA2BASE")
dbGotop()
Return()











Static Function F2T0FilialProcessa(cResul02FilialProcessa, cResul03TipoProcessa, cResul04GrupoProcessa)

Local cQUERY 			:= ""
Local nLko						:= 0
Local	cOrigem			:= ""
Local	cDestino		:= ""
Local bCampo
LOCAL nOpcA 				:= 0
Local nFields
Local cPos01ORG_NAME			:= ""
Local nLko													:= 0

cQUERY := " SELECT  SA4.R_E_C_N_O_ AS SA4RECNO  , SA4.A4_FILIAL, SA4.A4_COD  "
cQUERY := cQUERY + " FROM " + RetSqlName("SA4")+" SA4 "
cQUERY := cQUERY + " WHERE  SA4.D_E_L_E_T_  <> '*'   "
cQUERY := cQUERY + "  ORDER BY SA4.A4_FILIAL, SA4.A4_COD "
cQuery:=ChangeQuery(cQuery)
TcQuery cQuery ALIAS SA4X NEW
 
dBSelectArea('SA4')
dbGotop()
nFields := SA4->(FCount())

dBSelectArea('SA4X')
dbGotop()
While !eof()
						dbSelectArea("SA4")	
						dbGotop()
						dbGoto(SA4X->SA4RECNO)      

						If AllTrim(SA4->A4_ENDNOT) 	<>  "1"	// PARTICIPA =1
									dBSelectArea('SA4X')
									dbSkip()
									Loop
						Endif			
						
						If UPPER(AllTrim(SA4->A4_EST)) <> "EX" .AND. 	Empty(SA4->A4_CGC)					
									dBSelectArea('SA4X')
									dbSkip()
									Loop
						Endif									
						
						
/*
						// Implementa Filtro
						If AllTrim(SA4->A4_TELEX)	<> "1"		// PARTICIPA =1
									dBSelectArea('SA4X')
									dbSkip()
									Loop
						Endif			
						If Empty(SA4->A4_CODFID)
									dBSelectArea('SA4X')
									dbSkip()
									Loop
						Endif			
*/

      // Atualiza os campos virtualizados
      F110SA4IncluiRegistro() 
							dBSelectArea('SA4X')
							dbSkip()
Enddo

dBSelectArea('SA4X')
SA4X->(DbCloseArea())
dbSelectArea("PRIFIOSA2BASE")
dbGotop()
Return()




























//-------------------------------------------------------------------
/*{Protheus.doc} F01ExibeResultado
Exibe resultado de saldos 


@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function F01ExibeResultado()


Local aCampos
Local nCont := 0
Local aCampos			:= {}
Local oBrowse
Local cChave := ""

Private aCols		:= {}
Private aRotina		:= BMenuDef()
Private PRIFIOSA2BASE					// :="" //Alias da tabela temporaria com os dados

// cSA2NomeArq:=CriaTrab(Nil,.F.)

DBSelectArea("PRIFIOSA2BASE")		
dbGotop()

// reordena a tabela pelo codigo FIO8A0
DBSelectArea("PRIFIOSA2BASE")

//cChave := "A2_CV2009+A2_FILIAL"
//PRIFIOSA2BASE->(DbCreateIndex(cSA2NomeArq, cChave,{|| &cChave},.F.))
dbGotop()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("PRIFIOSA2BASE")		
oBrowse:SetDescription("Prima - FIO ANALISE DE DADOS SA2 EXPORTAÇÃO")
oBrowse:SetWalkthru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:DisableConfig()

////															01									02						03			04					05					06																																	07													08									09
//AADD(aIXB16_CamposTratados, {"MIGRAR" , "SA2" , "c" ,	002 , 000 	, PesqPict("SA2"  ,"A2_FILIAL" 	) ,  "A2_FILIAL" 	, "FILIAL" , "PRODUTO - ENGENHARIA	" })   

For nLko	:= 1 To Len(aIXB16_CamposTratados)
				// Verifica se campo é elegivel para impressão
				//If AllTrim(aIXB16_CamposTratados[nLko][01]) <>"MIGRAR"
				//			Loop
				//ENDIF			
				If Substr(aIXB16_CamposTratados[nLko][09],1,3) <> "F00"	
							Loop
				Endif
				// 																			Titulo da coluna																									,Code-Block de carga dos dados																																								,Tipo de dados																															,Picture																																,2=Direita																																												,Tamanho																																, Decimal																																	,Permite Editar		,apos edição													,exibe imagem		,duplo clique												,edição (ReadVar)			,clique no header		,detalhes do Browse						,Opções de carga dos dados (Ex: 1=Sim, 2=n?o)																																																						
				//oBrowse:AddColumn({"["+aIXB16_CamposTratados[nLko][07]+"]" +	,	&("{|| PRIFIOSA2BASE->" + aIXB16_CamposTratados[nLko][07]  +"}")								,aIXB16_CamposTratados[nLko][03] 	 										,aIXB16_CamposTratados[nLko][06]								,IIF(aIXB16_CamposTratados[nLko][03]="C",1,2)								,aIXB16_CamposTratados[nLko][04]									,aIXB16_CamposTratados[nLko][05]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																												
				  oBrowse:AddColumn({aIXB16_CamposTratados[nLko][08]											,	&("{|| PRIFIOSA2BASE->" + aIXB16_CamposTratados[nLko][07]  +"}")								,aIXB16_CamposTratados[nLko][03] 	 										,aIXB16_CamposTratados[nLko][06]								,IIF(aIXB16_CamposTratados[nLko][03]="C",1,2)								,aIXB16_CamposTratados[nLko][04]									,aIXB16_CamposTratados[nLko][05]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																												
Next nLko

oBrowse:Activate()
dbSelectArea("SA2")
Return












//------------------------------------------------------------------------------------------
/* {Protheus.doc} BMenuDef
Menu Funcional

@author    Paulo Melo Prima
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------

Static Function BMenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE""										ACTION "U_PPBFL11A('FILTROA')"			OPERATION 5 ACCESS 0	
Return aRotina








//------------------------------------------------------------------------------------------
/* {Protheus.doc} 
Gera Filtro Browse com materiais para campo PRIFIOSA2BASE->FILTROA  := "SIM"

@author    Paulo Melo Prima
@version   1.80
@since     20/12/2016
@protected

*/
//------------------------------------------------------------------------------------------

User Function PPBFL11A(cPar01Funcao)

//PLAN088()

Return(NIL)



//------------------------------------------------------------------------------------------
/* {Protheus.doc} 

@author    Paulo Melo Prima
@version   
@since     
@protected

*/
//------------------------------------------------------------------------------------------

Static Function FunPA2_DESC_P(cPar02NomeCampo )

// Retorna descrição Portugues DE CAMPOS TIPO MEMO

Local cRetorno	:= ""
Local aArea				:= GetArea()

/*
DbSelectArea("SA2")
dbSetOrder(1)
dbGotop()
If !dbSeek(xFilial("SA2") + cPar01Material )
			RestArea( aArea )
   Return(cRetorno)
Endif
*/

cQUERY :=      " SELECT  *  "
cQUERY := cQUERY + " FROM " + RetSqlName("SYP")+" SYP "
cQUERY := cQUERY + " WHERE  SYP.D_E_L_E_T_  <> '*'     AND SYP.YP_FILIAL='"+xFilial("SYP")+"'   "

Do Case
Case cPar02NomeCampo = "A2_EXPNAL"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_EXPNAL'  AND YP_CHAVE = '" + SA2->A2_EXPNAL  + "' "
Case cPar02NomeCampo = "A2_EXPNCM"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_EXPNCM'  AND YP_CHAVE = '" + SA2->A2_EXPNCM  + "' "
Case cPar02NomeCampo = "A2_SUGDESC"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_SUGDESC'  AND YP_CHAVE = '" + SA2->A2_SUGDESC  + "' "
Case cPar02NomeCampo = "A2_ASGPN"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_ASGPN'  AND YP_CHAVE = '" + SA2->A2_ASGPN  + "' "
Case cPar02NomeCampo = "A2_OBS"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_OBS'  AND YP_CHAVE = '" + SA2->A2_OBS  + "' "

Case cPar02NomeCampo = "A2_VM_P"	// VALIDADO E FUNCIONAL     E_MSMM(SA2->A2_DESC_P,36)
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_DESC_P'  AND YP_CHAVE = '" + SA2->A2_DESC_P  + "' "
Case cPar02NomeCampo = "A2_VM_I"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_DESC_I'  AND YP_CHAVE = '" + SA2->A2_DESC_I  + "' "


Case cPar02NomeCampo = "A2_VM_GI"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_VM_GI'  AND YP_CHAVE = '" + SA2->A2_VM_GI  + "' "
Case cPar02NomeCampo = "A2_DESC_P"
					cQUERY := cQUERY + " AND YP_CAMPO = 'A2_DESC_P'  AND YP_CHAVE = '" + SA2->A2_DESC_P  + "' "	// EXISTE
EndCase

	// A2_DESC_I
	
					
cQUERY := cQUERY + "  ORDER BY YP_SEQ "
cQuery:=ChangeQuery(cQuery)
TcQuery cQuery ALIAS SYPX NEW
dBSelectArea('SYPX')
dbGotop()
While !eof()
      cRetorno   := cRetorno + AllTrim(SYPX->YP_TEXTO)
      dbSkip()
Enddo
dbSelectArea('SYPX')
SYPX->(dbCloseArea())

RestArea( aArea )
Return(cRetorno)      






//------------------------------------------------------------------------------------------
/* {Protheus.doc} CMenuDef
Menu Funcional

@author    Paulo Melo Prima
@version   1.00
@since     20/12/2016
@protected

*/
//------------------------------------------------------------------------------------------

Static Function CMenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE""										ACTION 'U_PPBFL11()'			OPERATION 5 ACCESS 0	
Return aRotina














/* {Protheus.doc} CMenuDef
Menu Funcional

@author    Paulo Melo Prima
@version   1.00
@since     20/12/2016
@protected

*/


Static Function TXT01Importar(cPar01AnoMod7)
Local cLinha := ""  
Local nLinha := 0
Local aDados := {}
Local aDados2 := {}
Local nTamLinha := 0
Local nTamArq:= 0
Local cArqImpor	:= cPar01AnoMod7     // "F:\tmp\MOD72018.TXT"
Local	nCont := 0
Local lExcluirReg		:= .F.
Local cFOLHA							:= ""

aIXB16_CamposTratados	:= {}


//Valida arquivo
If !file(cArqImpor)
    Aviso("Arquivo", cArqImpor +   "Arquivo não selecionado ou invalido.",{"Sair"},1)
    Return
Else     
    //+---------------------------------------------------------------------+
    //| Abertura do arquivo texto                                           |
    //+---------------------------------------------------------------------+
    nHdl := fOpen(cArqImpor)

    If nHdl == -1 
        IF FERROR()== 516 
            ALERT("Feche a planilha que gerou o arquivo.")
        EndIF
    EndIf
    
    //+---------------------------------------------------------------------+
    //| Verifica se foi possível abrir o arquivo                            |
    //+---------------------------------------------------------------------+
    If nHdl == -1
        cMsg := "O arquivo de nome "+cArqImpor+" nao pode ser aberto! Verifique os parametros."
        MsgAlert(cMsg,"Atencao!")
        Return
    Endif
    
    //+---------------------------------------------------------------------+
    //| Posiciona no Inicio do Arquivo                                      |
    //+---------------------------------------------------------------------+
    FSEEK(nHdl,0,0)
    
    //+---------------------------------------------------------------------+
    //| Traz o Tamanho do Arquivo TXT                                       |
    //+---------------------------------------------------------------------+
    nTamArq:=FSEEK(nHdl,0,2)
    
    //+---------------------------------------------------------------------+
    //| Posicona novamemte no Inicio                                        |
    //+---------------------------------------------------------------------+
    FSEEK(nHdl,0,0)
    
    //+---------------------------------------------------------------------+
    //| Fecha o Arquivo                                                     |
    //+---------------------------------------------------------------------+
    fClose(nHdl)
    FT_FUse(cArqImpor)  //abre o arquivo 
    FT_FGOTOP()         //posiciona na primeira linha do arquivo      
    nTamLinha := Len(FT_FREADLN()) //Ve o tamanho da linha
    FT_FGOTOP()
    
    //+---------------------------------------------------------------------+
    //| Verifica quantas linhas tem o arquivo                               |
    //+---------------------------------------------------------------------+
    nLinhas := nTamArq/nTamLinha
    
    ProcRegua(nLinhas)

    aDados:={}  
    nCont := 0
    While !FT_FEOF() //Ler todo o arquivo enquanto não for o final dele
       
        IncProc('Importando Linha: ' + Alltrim(Str(nCont)) )
      
        clinha := FT_FREADLN() 
								

								// Grava registro
								Do Case
								Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													DBSelectArea("Mod7Tab")
													Reclock("Mod7Tab",.T.)
													Mod7Tab->LINHA2017			:= clinha    // B1_PPB13 PARA ANO DE 2017
													MsUnlock()
								Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													DBSelectArea("Mod7Tab")
													Reclock("Mod7Tab",.T.)
													Mod7Tab->LINHA2018			:= clinha    // B1_PPB13 PARA ANO DE 2018
													MsUnlock()
								EndCase

								nCont := nCont + 1
        FT_FSKIP()
    EndDo

    FT_FUse()
    fClose(nHdl)
EndIf

// Inicia processo de limpesa de CAMPOS
DBSelectArea("Mod7Tab")
dbGotop()
While !eof()
								lExcluirReg		:= .F.
								Do Case
								Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													If "REGISTRO DE INVENT"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "| FIRMA:"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "INSC.EST."	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "|CLASSIFICA"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "FISCAL"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "EM ESTOQUE"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "ATIVO IMOBILIZADO"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "VALORES"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "+----------------"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "|             |"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If Empty(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "|                                                                                                                                  |"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf																	
													If "|----------------------------------------------------------------------------------------------------------------------------------|"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			




								Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													If "REGISTRO DE INVENT"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "| FIRMA:"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "INSC.EST."	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "|CLASSIFICA"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "FISCAL"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "EM ESTOQUE"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "ATIVO IMOBILIZADO"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "VALORES"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "+----------------"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "|             |"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If Empty(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "|                                                                                                                                  |"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf																	
													If "|----------------------------------------------------------------------------------------------------------------------------------|"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			




								EndCase
	
								If lExcluirReg		= .T.
											Reclock("Mod7Tab",.F.)
											dbDelete()
											MsUnlock()
								Endif			
								
								dbSkip()
EndDo

// Inicia processo de gravar CAMPOS

/*
| FOLHA: 000.000                ESTOQUES EXISTENTES EM: 31/12/2018                                                                 |                                                                    
1234567890
         1234567
|73269090     | IMPDXXI82064X1 - TRAVA METALICA PAR  | PC |         0,000|           0,00000|              0,00|                   |
									1				5    2 		
1234567890123456789012345678901234567890


*/

DBSelectArea("Mod7Tab")
dbGotop()
cFOLHA							:= ""
While !eof()
						Do Case
						Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2017
														cFOLHA							:= SUBSTR(Mod7Tab->LINHA2017,10,7)
														dbSkip()
														Loop
											Endif
											
											Reclock("Mod7Tab",.F.)
											Mod7Tab->B1_PPB13	:= cFOLHA
											Mod7Tab->B1_COD	:= AllTrim(SUBSTR(Mod7Tab->LINHA2017,16,16))
											MsUnlock()

						Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2018
														cFOLHA							:= SUBSTR(Mod7Tab->LINHA2018,10,7)
														dbSkip()
														Loop
											Endif
											
											Reclock("Mod7Tab",.F.)
											Mod7Tab->B1_PPB14	:= cFOLHA
											Mod7Tab->B1_COD	:= AllTrim(SUBSTR(Mod7Tab->LINHA2018,16,16))
											MsUnlock()
														
						EndCase
						dbSkip()
EndDo
						

// Atualiza cadastro do MATERIAL campos Folha modelo 7 do componente
// Primeira etapa.
// Exclui registro FOLHA
DBSelectArea("Mod7Tab")
dbGotop()
While !eof()
						Do Case
						Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2017
															Reclock("Mod7Tab",.F.)
															dbDelete()
															MsUnlock()
											Endif				

						Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2018
															Reclock("Mod7Tab",.F.)
															dbDelete()
															MsUnlock()
											Endif																		
						EndCase
						dbSkip()
EndDo

// Primeira etapa.
// Atualiza Cadastro do material
DBSelectArea("Mod7Tab")
dbGotop()
While !eof()
						dbSelectArea("SB1")
						dbSetOrder(1)
						dbGotop()
						If dbSeek(xFilial("SB1") + Mod7Tab->B1_COD )
									Reclock("SB1",.F.)
									Do Case
									Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
														SB1->B1_PPB13	:= AllTrim(SB1->B1_PPB13) + " " + Mod7Tab->B1_PPB13
									Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
														SB1->B1_PPB14	:= AllTrim(SB1->B1_PPB14) + " " + Mod7Tab->B1_PPB14
									EndCase					
									MsUnlock()
						Endif
															
						DBSelectArea("Mod7Tab")
						dbSkip()
EndDo


Return()





// ProcRegua(len(aDados))
// Inicia processo para separação de informações
// ETAPA01. GERA SEQUENCIA SEPARAÇÃO
For i := 1 to len(aDados)
				////////////////////////////////////////////////////////////////////////////////////////
				// VERIFICA SE FOI INCLUIDO A TAG _COMENTARIO_ A QUAL INFORMA PARA NÃO TRATAR A linha
				If "_COMENTARIO_" $ aDados[i]
								Loop
				Endif				
				aadd(aDados2,{"F"+StrZero(i,6)  ,aDados[i], "" })
Next i

// ETAPA02. QUALIFICA O CAMPO
/*
For i := 1 to len(aDados2)
				Do Case
				Case "A2_" $ aDados2[i,2]
									aDados2[i,3] = "SA2"
				Case "TEMPLATE" $ aDados2[i,2]
									aDados2[i,3] = "FIO01TEMPLATE"
				Case "REGRA1010" $ aDados2[i,2]
									aDados2[i,3] = "REGRA1010"
				EndCase
Next i
*/				

									

// Etapa Final. Estrutura resultado no array final de processamento
For i := 1 to len(aDados2)
//		MsgBox(StrZero(i,4) + " - " +  aDados2[i,2] )

//  do do 			
				//																														01									02						03																								04																					05																					06																																07														08																																		09																																		
				//	AADD(aIXB16_CamposTratados, {"MIGRAR" 		,"SA2" 	, "C" 																			,	015 																		, 000 																	, PesqPict("SA2"  ,"A2_FILIAL" 	) ,  "EMPRESA" 			, "EMPRESA" 																								, "000100-PRODUTO - ENGENHARIA	" })   
				// AADD(aIXB16_CamposTratados, {"MIGRAR" 		,"SB2" 	,TAMSX3("B2_QATU")[3] 			, TAMSX3("B2_QATU")[1] 	,TAMSX3("B2_QATU")[2]  , PesqPict("SB2"  ,"B2_QATU" 		) 	,  "B2QATU00" 		, "Filial 00-MG-Saldo Atual" 							, "000220-PADRÃO" })   
				aadd(aIXB16_CamposTratados,{				"MIGRAR" 		,"SA2" 	, IIF(aDados2[i,2] $ " A2_VM_P   A2_VM_I   ","C"         , IIF(aDados2[i,3]="SA2", TAMSX3(aDados2[i,2])[3],"C"))		 ,;											// 03-TIPO
									IIF(aDados2[i,2] $ " A2_VM_P    A2_VM_I  ",500  	,  									IIF(aDados2[i,3]="SA2", TAMSX3(aDados2[i,2])[1],050) ),;																// 04-TAMANHO
									IIF(aDados2[i,3]="SA2", TAMSX3(aDados2[i,2])[2],000),;																	// 05-DECIMAL
									IIF(aDados2[i,2] $ " A2_VM_P   A2_VM_I  ","@!"  	,  IIF(aDados2[i,3]="SA2", PesqPict("SA2",aDados2[i,2]),"@")) ,;												// 06-PICTURE
									aDados2[i,1],;																																																												// 07-CAMPO	// IIF(" A2_" $ aDados2[i,2], AllTrim(aDados2[i,2],AllTrim(aDados2[i,1])),;					// 07-CAMPO																																																								
									aDados2[i,2],; 	// IIF(" A2_" $ aDados2[i,2], aDados2[i,2],aDados2[i,1]),;																			// 08-DESCRIÇÃO																																																								
									aDados2[i,1]	,;	  																																																								// 09-SEQUENCIA EXIBIÇÃO
									aDados2[i,3]	 })   																																																							// 10-origem do campo  SA2/FIO/PRIMA

Next i

// Inicia tratamento para ajuste de contantes que carregam campos do tipo MEMO, adequando o tamanho para 500 posições
For i := 1 to len(aDados2)
				//MsgBox("CAMPO " + Upper(AllTrim(aIXB16_CamposTratados[i][08])))			
				Do Case
				Case Upper(AllTrim(aIXB16_CamposTratados[i][08])) = "DESCRIPTION" 
									aIXB16_CamposTratados[i][04]	:= 130
									//MsgBox("Achou " + Upper(AllTrim(aIXB16_CamposTratados[i][08])))			
				Case Upper(AllTrim(aIXB16_CamposTratados[i][08])) = "LONG_DESCRIPTION" 
									aIXB16_CamposTratados[i][04]	:= 500
									//MsgBox("Achou " + Upper(AllTrim(aIXB16_CamposTratados[i][08])))			
				Case Upper(AllTrim(aIXB16_CamposTratados[i][08])) = "A2_VM_I" 
									aIXB16_CamposTratados[i][04]	:= 500
									//MsgBox("Achou " + Upper(AllTrim(aIXB16_CamposTratados[i][08])))			
				Case Upper(AllTrim(aIXB16_CamposTratados[i][08])) = "A2_EXPNCM" 
									aIXB16_CamposTratados[i][04]	:= 500
									//MsgBox("Achou " + Upper(AllTrim(aIXB16_CamposTratados[i][08])))												
				EndCase
Next i							

ASORT(aIXB16_CamposTratados,,, { |x, y| x[9] < y[9] })   // gera Sort do Array
Return()








/*
{Protheus.doc} 


@param: cPar01A2_COD = Codigo da Filial que sera processada
@author: Prima - Paulo Melo
@since: 12/12/2016
@version:  P01A
@Uso: 

--*/
Static Function REGRA1010SA2(cxPar01Tipo, cPar02Tabela)

Local cRetorno	:= ""		// Retorno
Local nPosicao	:= 0
Local nTamanho	:= 0
Local	cA2_END		:= ""
Local cA2_CGC		:= ""
Local cA2_CONTATO	:= ""

Local nPosicao	:= 0
Local nTamanho	:= 0
Local	cA2_END		:= ""
Local cA2_CGC		:= ""
Local cA2_CONTATO	:= ""


Do Case
Case Upper(AllTrim(cxPar01Tipo))  == "NOME_VENDEDOR"	
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= 	UPPER(SA2->A2_NOME)			// cRetorno	:= 	UPPER(SA2->A2_YXMLRAZ)
					Case cPar02Tabela	= "SA4"
										cRetorno	:= 	UPPER(SA4->A4_NOME)
					EndCase

Case Upper(AllTrim(cxPar01Tipo))  == "ENDERECO" 			// "ADDRESS1"	
					Do Case
					Case cPar02Tabela	= "SA2"
										cA2_END		:= AllTrim(UPPER(SA2->A2_END))
										nTamanho	:= Len(cA2_END)
										nPosicao	:= At(",",cA2_END)
										If nPosicao <> 0
													cRetorno	:= Left(cA2_END, nPosicao -1)
										Else
													cRetorno	:= cA2_END
										Endif			

										cRetorno	:= 	AllTrim(cRetorno)
										Do Case	
										Case UPPER(Substr(cRetorno,1,4)) == "AVE."
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -4)
										Case UPPER(Substr(cRetorno,1,3)) == "AV:"
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,3)) == "AVE"
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,3)) == "AV."
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,3)) == "AV "
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,2)) == "R."
															cRetorno	:= "RUA " + Right(cRetorno,Len(cRetorno) -2)
										Case UPPER(Substr(cRetorno,1,2)) == "R "
															cRetorno	:= "RUA " + Right(cRetorno,Len(cRetorno) -2)
										Case UPPER(Substr(cRetorno,1,4)) == "RUA:"
															cRetorno	:= "RUA" + Right(cRetorno,Len(cRetorno) -4)
										EndCase			
																		
					Case cPar02Tabela	= "SA4"
										cA2_END		:= AllTrim(UPPER(SA4->A4_END))
										nTamanho	:= Len(cA2_END)
										nPosicao	:= At(",",cA2_END)
										If nPosicao <> 0
													cRetorno	:= Left(cA2_END, nPosicao -1)
										Else
													cRetorno	:= cA2_END
										Endif								
										
										cRetorno	:= 	AllTrim(cRetorno)
										Do Case	
										Case UPPER(Substr(cRetorno,1,4)) == "AVE."
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -4)
										Case UPPER(Substr(cRetorno,1,3)) == "AV:"
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,3)) == "AVE"
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,3)) == "AV."
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,3)) == "AV "
															cRetorno	:= "AVENIDA " + Right(cRetorno,Len(cRetorno) -3)
										Case UPPER(Substr(cRetorno,1,2)) == "R."
															cRetorno	:= "RUA " + Right(cRetorno,Len(cRetorno) -2)
										Case UPPER(Substr(cRetorno,1,2)) == "R "
															cRetorno	:= "RUA " + Right(cRetorno,Len(cRetorno) -2)
										Case UPPER(Substr(cRetorno,1,4)) == "RUA:"
															cRetorno	:= "RUA" + Right(cRetorno,Len(cRetorno) -4)
										EndCase			
										
					EndCase					


					
Case Upper(AllTrim(cxPar01Tipo))  == "NUMERO"				// "ADDRESS2"
					Do Case
					Case cPar02Tabela	= "SA2"
										cA2_END		:= AllTrim(UPPER(SA2->A2_END))
										nTamanho	:= Len(cA2_END)
										nPosicao	:= At(",",cA2_END)
										If nPosicao <> 0
													cRetorno	:= AllTrim(Right(cA2_END,nTamanho - (nPosicao ) ))
										Else
													cRetorno	:= ""			
										Endif			
					Case cPar02Tabela	= "SA4"
										cA2_END		:= AllTrim(UPPER(SA4->A4_END))
										nTamanho	:= Len(cA2_END)
										nPosicao	:= At(",",cA2_END)
										If nPosicao <> 0
													cRetorno	:= AllTrim(Right(cA2_END,nTamanho - (nPosicao ) ))
										Else
													cRetorno	:= ""			
										Endif								
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "BAIRRO"		// "ADDRESS4"
					Do Case
					Case cPar02Tabela	= "SA2"
					cRetorno	:= UPPER(SA2->A2_BAIRRO)
					Case cPar02Tabela	= "SA4"
										cRetorno	:= UPPER(SA4->A4_BAIRRO)					
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "CIDADE"				// "CITY"	

					Do Case
					Case cPar02Tabela	= "SA2"			// A2_COD_MUN
										If Empty(SA2->A2_COD_MUN)
													cRetorno	:= SA2->A2_MUN
										Else
													cRetorno	:= POSICIONE("CC2",1,xFilial("CC2") + SA2->A2_EST + SA2->A2_COD_MUN,"CC2_MUN")				// UPPER(SA2->A2_MUN)
										Endif			
										
					Case cPar02Tabela	= "SA4"
										If Empty(SA4->A4_COD_MUN)
													cRetorno	:= SA4->A4_MUN
										Else
													cRetorno	:= POSICIONE("CC2",1,xFilial("CC2") + SA4->A4_EST + SA4->A4_MUN,"CC2_MUN")	 // UPPER(SA4->A4_MUN)					
										Endif			
										
					EndCase



Case Upper(AllTrim(cxPar01Tipo))  == "ESTADO"			// "STATE"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= UPPER(SA2->A2_EST)
					Case cPar02Tabela	= "SA4"
										cRetorno	:= UPPER(SA4->A4_EST)					
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "CEP"		// "POSTAL_CODE"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= SA2->A2_YXMLCEP
					Case cPar02Tabela	= "SA4"
										cRetorno	:= SA4->A4_CEP
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "PAIS"  	// "COUNTRY"
					Do Case
					Case cPar02Tabela	= "SA2"					
										cRetorno	:= "BR"		// SA2->
					Case cPar02Tabela	= "SA4"
										cRetorno	:=  "BR"					
					EndCase

Case Upper(AllTrim(cxPar01Tipo))  == "TIPO_ESTABELECIMENTO"	
					Do Case
					Case cPar02Tabela	= "SA2"
										Do Case
										Case SA2->A2_EST = "EX"					
															cRetorno	:= "IMPORTACAO"
										Case Substr(SA2->A2_COD,1,2) = "PF" .AND. Substr(SA2->A2_COD,3,1) $ " 0 1 2 3 4 5 6 7 8 9 "
															cRetorno	:= "AUTORIDADE FISCAL"
										Otherwise					
															cRetorno	:= "COMERCIAL"
										EndCase					

					Case cPar02Tabela	= "SA4"
										cRetorno	:= "TRANSPORTADORA"					
					EndCase


Case Upper(AllTrim(cxPar01Tipo))  == "TIPO_CONTRIBUINTE"	
					Do Case
					Case cPar02Tabela	= "SA2"
										Do Case 
										Case Upper(AllTrim(SA2->A2_TIPO)) =		"F" // F=Fisico;J=Juridico;X=Outros
															cRetorno	:= "1"
										Case Upper(AllTrim(SA2->A2_TIPO)) =	"J" // F=Fisico;J=Juridico;X=Outros
															cRetorno	:= "2"
										Otherwise					
															cRetorno	:= "3"										
										EndCase					
					Case cPar02Tabela	= "SA4"
										cRetorno	:= "2"					
					EndCase


/*					
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= SA2->A2_TIPO
					Case cPar02Tabela	= "SA4"
										cRetorno	:= "J"
					EndCase
*/					
					
Case Upper(AllTrim(cxPar01Tipo))  == "TIPO_FORNECEDOR"	

					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= "VENDOR"
					Case cPar02Tabela	= "SA4"
										cRetorno	:= "TRANSPORTADOR"					
					EndCase



//					Do Case
//					Case cPar02Tabela	= "SA2"
//										cRetorno	:= SA2->A2_TIPO
//					Case cPar02Tabela	= "SA4"
//										cRetorno	:= "J"
//					EndCase



/*
					Do Case
					Case cPar02Tabela	= "SA2"
										Do Case 
										Case Upper(AllTrim(SA2->A2_TIPO)) =		"F" // F=Fisico;J=Juridico;X=Outros
															cRetorno	:= "1"
										Case Upper(AllTrim(SA2->A2_TIPO)) =	"J" // F=Fisico;J=Juridico;X=Outros
															cRetorno	:= "2"
										Otherwise					
															cRetorno	:= "3"										
										EndCase					
					Case cPar02Tabela	= "SA4"
										cRetorno	:= "2"					
					EndCase
*/					
Case Upper(AllTrim(cxPar01Tipo))  == "RAIZ_VENDOR"	
					Do Case
					Case cPar02Tabela	= "SA2"
										cA2_CGC		:= AllTrim(SA2->A2_CGC)
										// nPosicao	:= nPosicao	:= At("/",cA2_END)
										// nTamanho	:= Len(cA2_CGC)
										cRetorno	:= Left(cA2_CGC, 8 )
					Case cPar02Tabela	= "SA4"
										cA2_CGC		:= AllTrim(SA4->A4_CGC)
										// nPosicao	:= nPosicao	:= At("/",cA2_END)
										// nTamanho	:= Len(cA2_CGC)
										cRetorno	:= Left(cA2_CGC, 8 )					
					EndCase

Case Upper(AllTrim(cxPar01Tipo))  == "CNPJ9"				// "GLOBAL_ATTRIBUTE3"// VER ATE O CARACTER BARRA   - 07.620.567/0002-90
/*
CNPJ: 07.620.567/0001-00
						12345678 9
RAIZ: 07620567	0001 
FILIAL : 0001
Validador :  00
         1
12345678901234
59694729000239
007355049

*/

					Do Case
					Case cPar02Tabela	= "SA2"
										cA2_CGC		:= AllTrim(SA2->A2_CGC)
										// nPosicao	:= nPosicao	:= At("/",cA2_END)
										// nTamanho	:= Len(cA2_CGC)
										cRetorno	:= Left(cA2_CGC, 8 )
					Case cPar02Tabela	= "SA4"
										cA2_CGC		:= AllTrim(SA4->A4_CGC)
										cRetorno	:= Left(cA2_CGC, 8 )					
					EndCase					
Case Upper(AllTrim(cxPar01Tipo))  == "CNPJ4"								// "GLOBAL_ATTRIBUTE4"
					Do Case
					Case cPar02Tabela	= "SA2"
										cA2_CGC		:= AllTrim(SA2->A2_CGC)
												// nPosicao	:= nPosicao	:= At("/",cA2_END)
												// nTamanho	:= Len(cA2_CGC)
										cRetorno	:= Substr(cA2_CGC, 9,4)
					Case cPar02Tabela	= "SA4"
										cA2_CGC		:= AllTrim(SA4->A4_CGC)
										cRetorno	:= Substr(cA2_CGC, 9,4)					
					EndCase					
Case Upper(AllTrim(cxPar01Tipo))  == "CNPJ2"							// "GLOBAL_ATTRIBUTE5"
					Do Case
					Case cPar02Tabela	= "SA2"
										cA2_CGC		:= AllTrim(SA2->A2_CGC)
										// nPosicao	:= nPosicao	:= At("/",cA2_END)
										// nTamanho	:= Len(cA2_CGC)
										cRetorno	:= Right(cA2_CGC,2)
					Case cPar02Tabela	= "SA4"
										cA2_CGC		:= AllTrim(SA4->A4_CGC)
										// nPosicao	:= nPosicao	:= At("/",cA2_END)
										// nTamanho	:= Len(cA2_CGC)
										cRetorno	:= Right(cA2_CGC,2)					
					EndCase					
Case Upper(AllTrim(cxPar01Tipo))  == "IE"					// "GLOBAL_ATTRIBUTE6"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= F011BlimpaString( AllTrim(SA2->A2_INSCR))	    
					Case cPar02Tabela	= "SA4"
										cRetorno	:= F011BlimpaString( AllTrim(SA4->A4_INSEST))	        
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "CONTATO_PRIMEIRO_NOME"	// "CONTACT_FIRST_NAME"
					Do Case
					Case cPar02Tabela	= "SA2"
          cA2_CONTATO	:= AllTrim(UPPER(SA2->A2_CONTATO) )
										nTamanho				:= Len(cA2_CONTATO)
										If nTamanho				= 0
													cRetorno	:= "" 
										Else
													nPosicao				:= nPosicao	:= At(" ",cA2_CONTATO)
													If nPosicao = 0
																cRetorno				:= cA2_CONTATO
													Else
																cRetorno				:= Left(cA2_CONTATO, nPosicao - 1 ) 
													Endif
										Endif
					Case cPar02Tabela	= "SA4"
          cA2_CONTATO	:= AllTrim(UPPER(SA4->A4_CONTATO) )
										nTamanho				:= Len(cA2_CONTATO)
										If nTamanho				= 0
													cRetorno	:= "" 
										Else
													nPosicao				:= nPosicao	:= At(" ",cA2_CONTATO)
													If nPosicao = 0
																cRetorno				:= cA2_CONTATO
													Else
																cRetorno				:= Left(cA2_CONTATO, nPosicao - 1 ) 
													Endif
										Endif					
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "CONTATO_ULTIMO_NOME"		// "CONTACT_LAST_NAME"
					Do Case
					Case cPar02Tabela	= "SA2"
          cA2_CONTATO	:= AllTrim(UPPER(SA2->A2_CONTATO) )
										nTamanho				:= Len(cA2_CONTATO)
										If !Empty(cA2_CONTATO)
          			nPosicao				:= nPosicao	:= At(" ",cA2_CONTATO)
												If nPosicao = 0
															cRetorno	:= "" 
												Else
															cRetorno				:= Right(cA2_CONTATO, nTamanho - nPosicao ) 
												Endif	
										Else
													cRetorno				:= ""			
										Endif			
					Case cPar02Tabela	= "SA4"
          cA2_CONTATO	:= AllTrim(UPPER(SA4->A4_CONTATO) )
										nTamanho				:= Len(cA2_CONTATO)
										If !Empty(cA2_CONTATO)
          			nPosicao				:= nPosicao	:= At(" ",cA2_CONTATO)
												If nPosicao = 0
															cRetorno	:= "" 
												Else
															cRetorno				:= Right(cA2_CONTATO, nTamanho - nPosicao ) 
												Endif	
										Else
													cRetorno				:= ""			
										Endif			
					EndCase

Case Upper(AllTrim(cxPar01Tipo))  == "CONTATO_PHONE"		// "TELEPHONE"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= SA2->A2_TEL
					Case cPar02Tabela	= "SA4"
										cRetorno	:= SA4->A4_TEL					
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "CONTATO_EMAIL" 	// "EMAIL_ADDRESS"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= SA2->A2_YXMLEML  
					Case cPar02Tabela	= "SA4"
										cRetorno	:= SA4->A4_EMAIL  					
					EndCase					
Case Upper(AllTrim(cxPar01Tipo))  == "Mensagens"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= ""	// SA2->
					Case cPar02Tabela	= "SA4"
										cRetorno	:= ""						
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "NUMERO_BANCO"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= SA2->A2_BANCO  
					Case cPar02Tabela	= "SA4"
										cRetorno	:= ""
					EndCase					
Case Upper(AllTrim(cxPar01Tipo))  == "NUMERO_AGENCIA"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= F011BlimpaString( AllTrim(SA2->A2_AGENCIA))	    // SA2->A2_AGENCIA  
					Case cPar02Tabela	= "SA4"
										cRetorno	:= ""					
					EndCase					
Case Upper(AllTrim(cxPar01Tipo))  == "NUMERO_DA_CONTA"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= F011BlimpaString( AllTrim(SA2->A2_NUMCON))	     // SA2->A2_NUMCON  
					Case cPar02Tabela	= "SA4"
										cRetorno	:= ""					
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "NOME_BANCO"
					Do Case
					Case cPar02Tabela	= "SA2"
										If Empty(SA2->A2_BANCO)	
													cRetorno	:=  ""
										Else													
													cRetorno	:=  F01BANCO( AllTrim(SA2->A2_BANCO) , AllTrim(SA2->A2_AGENCIA),"NOME_BANCO")							// Posicione("SA6",1,xFilial("SA6") + SA2->A2_BANCO + SA2->A2_AGENCIA + SA2->A2_NUMCON , "A6_NOME") 
										Endif			
					Case cPar02Tabela	= "SA4"
										cRetorno	:= ""					
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "NOME_AGENCIA"
					Do Case
					Case cPar02Tabela	= "SA2"
												
//												do do 
//												IF AllTrim(SA2->A2_COD) = "CAS-M"
//															MSGBOX("ACHOU CASA M,IRANDA")
//												Endif			
										If Empty(SA2->A2_BANCO)	
													cRetorno	:=  ""
										Else													
													cRetorno	:= 	F011BANCO( AllTrim(SA2->A2_BANCO) , AllTrim(SA2->A2_AGENCIA),"NOME_BANCO")	
										Endif			
											

					Case cPar02Tabela	= "SA4"
										cRetorno	:= ""					
					EndCase
Case Upper(AllTrim(cxPar01Tipo))  == "ORG_ID"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= "321"
					Case cPar02Tabela	= "SA4"
										cRetorno	:= "321"
					EndCase

Case Upper(AllTrim(cxPar01Tipo))  == "FONE"
					Do Case
					Case cPar02Tabela	= "SA2"
										cRetorno	:= 	F011BlimpaString( AllTrim(SA2->A2_DDD) +   AllTrim(SA2->A2_TEL))	
					Case cPar02Tabela	= "SA4"
										cRetorno	:= F011BlimpaString( AllTrim(SA4->A4_DDD) 	+ AllTrim(SA4->A4_TEL))					
					EndCase



EndCase					
Return(cRetorno)
						
						
						
										

//do do






/*
{Protheus.doc} 

Inclui registro MESTRE
@param: 
@author: Prima - Paulo Melo
@since: 12/12/2016
@version:  P01A
@Uso: 

--*/
Static Function REGRA501Unifica()

Local	cOrigem			:= ""
Local	cDestino		:= ""

// INSPECTION_REQUIRED_FLAG
// A2_NOTAMIN - Nota Minima 
// A5_NOTA - Nota  
// Este critério atende casos onde o mesmo produto apresenta variação de qualidade de acordo com  seu  fornecedor. 
// Sempre que a nota do cadastro de produto x fornecedor ('A5_NOTA') for menor que a nota mínima informada no cadastro de produto ('A2_NOTAMIN'), o produto será enviado ao CQ.

//  Atualiza campo ORGANIZATION_CODE para valo = "MTR"
DBSelectArea("cAliasMESTRESA2")
dbGotop()
While !eof()
						Reclock("PRIFIOSA2BASE",.F.)
      For nLko			:= 1 To Len(aIXB16_CamposTratados)
										If aIXB16_CamposTratados[nLko][08]	= "ORGANIZATION_CODE"
     								cDestino		:= "cAliasMESTRESA2->" 							+ AllTrim(aIXB16_CamposTratados[nLko][07]	)			 				
     								cOrigem			:=  "MTR"
													&cDestino	:= cOrigem 
										Endif			
     	Next nLko									
      MsUnlock()		
						DBSelectArea("cAliasMESTRESA2")
						dbSkip()
EndDo
       
DBSelectArea("cAliasMESTRESA2")
dbGotop()
While !eof()
      // Atualiza os campos virtualizados
						dbSelectArea("PRIFIOSA2BASE")   
      Reclock("PRIFIOSA2BASE",.T.)
   			PRIFIOSA2BASE->A2_COD				:= cAliasMESTRESA2->A2_COD
   			PRIFIOSA2BASE->A2_CV2009	:= cAliasMESTRESA2->A2_CV2009

      For nLko			:= 1 To Len(aIXB16_CamposTratados)
     					cDestino		:= "PRIFIOSA2BASE->" 							+ AllTrim(aIXB16_CamposTratados[nLko][07]	)			 				
     					cOrigem			:=  "cAliasMESTRESA2->" + AllTrim(aIXB16_CamposTratados[nLko][07]	)			 				
										&cDestino	:= &cOrigem 
     	Next nLko									
						dbSelectArea("PRIFIOSA2BASE")   
      MsUnlock()		
						DBSelectArea("cAliasMESTRESA2")
						dbSkip()
EndDo
Return (NIL)						


//do do

						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
						 
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function FIO8A99()

Local aArea   					:= GetArea()
Local cXPar00UsoRotinaAutenticado		:= "@PRIMA"																										// Caracter - ASSINATURA PRIMA- Para evitar uso indevido da rotina
Local cXPar01																						:= ""																																// Caracter - Parametro Opcional da rotina. Uso em função do contexto.
Local cXPar02																						:= ""																																// Caracter - Parametro Opcional da rotina. Uso em função do contexto.
Local aXPar03																						:= {}																																// Array 			- Parametro Opcional da rotina. Uso em função do contexto.
Local aXPar04																						:= {}																																// Array 			- Parametro Opcional da rotina. Uso em função do contexto.
Local aXPar05																						:= {}																																// Array 			- Parametro Opcional da rotina. Uso em função do contexto.
Local cNomeArq																					:= ""


//////////////////////////
// Cria Tabela principal //
//////////////////////////
cNomeArq	:= "PRIFIOSA2BASE"
If TcCanOpen(cNomeArq)
	     TCSqlExec("DROP TABLE "  + cNomeArq )
Endif	 	
VM010F0GeraTab(cNomeArq)	
//DbCloseArea()

Return NIL






/** ------------------------------------------------------------------------------------------
{Protheus.doc} VM010F0GeraTab

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso: VXDM010 

------------------------------------------------------------------------------------------ **/
Static Function VM010F0GeraTab(cTable)		

	Local aFields 	:= {}
	Local aStruFile	:= {}
	Local aIndices	:= {}
	Local aTemp   	:= {}
	
	Local cUnique 	:= ""
	Local cDriver 	:= RDDSPED
	Local cOrd    	:= ""
	Local cOrdName	:= ""
	
	Local cDataBase := ""
	Local cAlias    := ""
	Local cServer   := ""
	Local cConType  := ""
	Local cHasMapper:= ""
	Local cProtect  := ""
	Local CTSerial	:= ""
	
	Local nPort     := 0
	Local nX
	
	Local lBuildIndex:= .F.
	Local lUnique
	Local lCreate := .F.


cUnique := "" // Define a chave unica da tabela //
			
//               01-Nome do Campo     02-Tipo Campo  03-Tamanho campo 04-Decimais Campo
aFields	:= FIO8A99A()



// Cria Indices			                                                           		
//Aadd(aIndices,{cUnique,"PK"})
Aadd(aIndices,{"A2_COD"	,"01"})
	
	// Processa  CTRE RDD                                             ³
		If cDriver == "CTREECDX"
		If (AllTrim(upper(GetPvProfString("general","ctreemode","local",GetAdv97()))) $ "SERVER,BOUNDSERVER")
			CTSerial := CTSerialNumber()
			If !CTChkSerial(CTSerial)
				UserException('CTreeServer license limited to ISAM / SXS files only. Serial Number ['+CTSerial+']')
			EndIf
		EndIf
	EndIf

	
		// Processa RDD TOP                                              ³
		If cDriver == "TOPCONN"
				// Conexão com TopConnect	
		If __nConecta == Nil
			cDataBase  := GetPvProfString("TopConnect","DataBase","ERROR",GetADV97())
			cAlias	   := GetPvProfString("TopConnect","Alias","ERROR",GetADV97())
			cServer	   := GetPvProfString("TopConnect","Server","ERROR",GetADV97())
			cConType   := Upper(GetPvProfString("TopConnect","Contype","TCPIP",GetADV97()))
			cHasMapper := Upper(GetPvProfString("TopConnect","Mapper","ON",GetADV97()))
			cProtect   := GetPvProfString("TopConnect","ProtheusOnly","0",GetADV97())
			nPort      := Val(GetPvProfString("TopConnect","Port","0",GetADV97()))
			
			cDataBase  := GetSrvProfString("TopDataBase",cDataBase)
			cAlias	   := GetSrvProfString("TopAlias",cAlias)
			cServer	   := GetSrvProfString("TopServer",cServer)
			cConType   := Upper(GetSrvProfString("TopContype",cConType))
			cHasMapper := Upper(GetSrvProfString("TopMapper",cHasMapper))
			cProtect   := GetSrvProfString("TopProtheusOnly",cProtect)
			nPort      := Val(GetSrvProfString("TopPort",StrZero(nPort,4,0)))
			
			If cProtect == "1"
				cProtect := "@@__@@"    //Assinatura de uso TOPConnect
			Else
				cProtect := ""
			EndIf
			If ! (AllTrim(cContype) $ 'TCPIP/NPIPE')
				Conout('TOPConnect (INI Protheus Server)','Contype: '+cConType)
				Ms_Quit()
			EndIf
			If ('ERROR' $ cDatabase)
				ConOut('TOPConnect (INI Protheus Server)', 'Database: '+cDatabase)
				Ms_Quit()
			EndIf
			If ('ERROR' $ cAlias)
				ConOut('TOPConnect (INI Protheus Server)', 'Alias: '+cAlias)
				Ms_Quit()
			EndIf
			If ('ERROR' $ cServer)
				ConOut('TOPConnect (INI Protheus Server)','Server: '+cServer)
				Ms_Quit()
			EndIf
			TCConType(cConType)
			If (("AS" $ cAlias) .And. ("400" $ cAlias))
				While (!KillApp() .and. !GlbLock())
					Sleep(100)
				EndDo
				__nConecta := TCLink(cDataBase,cServer,nPort)
				GlbUnlock()
			Else
				__nConecta := -1
				__nConecta := TCLink(cProtect+"@!!@"+cDataBase+"/"+cAlias,cServer,nPort)
				If (__nConecta < 0)
					Do Case
						Case (__nConecta == -34)
							ConOut("Excedeu licenças TopConnect")
							Ms_Quit()
						Case (__nConecta == -99)
							ConOut("Atualize TOP.Incompativel Versão Top.")
							Ms_Quit()
						OtherWise
							ConOut("Falha na conexao TOPConnect")
							Ms_Quit()
					EndCase
				EndIf
				TcInternal(8, "Totvs Services SPED Gateway")
			EndIf
		EndIf

		// Creating tables
		If (LockByName(cTable+cDriver,.F.,.F.,.T.))
			If !MSFile(RetArq(cDriver,cTable,.T.), ,cDriver)
				lCreate := .T.
				If TcSrvType() == "AS/400"
					TcCommit(5,.T.)
					DbCreate(cTable,aFields,"TOPCONN")
					TcCommit(5,.F.)
					TcSysExe("CHGOBJOWN OBJ("+AllTrim(cTable)+") OBJTYPE(*FILE) NEWOWN(QUSER)")
				Else
					DBCreate(cTable, aFields, cDriver)
				EndIf
				DbUseArea(.T.,cDriver,cTable,'__CREATETMP',.F.)
				If !Empty(cUnique) .And. !"AS"$TCSrvType()
					cUnique := ClearKey(cUnique)
					lUnique := TcCanOpen(cTable,cTable+"_UNQ")
					If (lUnique .And. Empty(cUnique)) .Or. (!lUnique .and. !Empty(cUnique))
						If TcUnique(cTable,cUnique) <> 0
							UserException('Erro em criar chave unica Index tabela '+cTable+'. '+TCSQLError()+" . Verifique se tabela esta em uso")
						EndIf
					EndIf
				EndIf
				DbCloseArea()
			Else

				// Analisa se tabela foi alterada
				Use &(cTable) Alias &(cTable) SHARED NEW Via cDriver
				aStruFile := dbStruct()
				dbCloseArea()
				If VM010F1CompTab(aFields,aStruFile)
					lBuildIndex := .T.
					// Analisa se tabela foi alterada
					aTemp := aFields
					If !TcAlter(cTable,aStruFile,aFields)
						UserException('Alterar Tabela em  '+cTable+' Não é possivel')
					ElseIf aScan(aFields,{|x| AllTrim(x[1])=="DATE"})<>0 .And. aScan(aFields,{|x| AllTrim(x[1])=="DATE_NFE"})==0
						TcSqlExec("UPDATE "+cTable+" SET VXD_C020 = DATE ")
						If !TcAlter(cTable,aStruFile,aTemp)
							UserException('Alterar Tabela em  '+cTable+' Não é possivel')
						EndIf
					EndIf
			    EndIf
			EndIf
			UnLockByName(cTable+cDriver,.F.,.F.,.T.)
		EndIf
	Else

/*
CTREE	- RDD
Criacao tabelas conforme definicao 
*/		
		If !MSFile(RetArq(cDriver,cTable,.T.), ,cDriver)
			If (LockByName(cTable+cDriver,.F.,.F.,.T.))
				lCreate := .T.
				cOrdName := FileNoExt(cTable)+RetIndExt()
				If (File(cOrdName))
					If (FErase(cOrdName) <> 0)
						ConOut("Erro ao Excluir Indice. Tabela em uso.")
						Ms_Quit()
					EndIf
				EndIf
				DBCreate(cTable, aStruct, cDriver)
				UnLockByName(cTable+cDriver,.F.,.F.,.T.)
			EndIf
		EndIf
	EndIf

	// Valida se indices estao criados
	cOrd := "00"
	For nX := 1 To Len(aIndices)
		cOrd     := Soma1(cOrd)
		cOrdName := RetArq(cDriver,cTable+cOrd,.F.)
		If (!MsFile(cTable,cOrdName,cDriver))
			lBuildIndex := .T.
			Exit
		EndIf
	Next nX
	//Gerar indices conforme definicao
	If lBuildIndex
		If (LockByName(cTable+cDriver,.F.,.F.,.T.))
			DbUseArea(.T.,cDriver,cTable,'__CREATETMP',.F.)
			dbClearIndex()
			If !NetErr()
				If cDriver == "TOPCONN"
					cOrd := "00"
					For nX := 1 To Len(aIndices)
						cOrd := Soma1(cOrd,2)
						cOrdName := cTable+cOrd
						If (TcCanOpen(cTable,cOrdName))
							cQuery := 'DROP INDEX ' + cTable + '.' + cOrdName
							If TcSqlExec(cQuery) <> 0
								cQuery := 'DROP INDEX ' + cOrdName
								TcSqlExec('DROP INDEX ' + cOrdName)
							EndIf
	                	EndIf															
					Next nX
					TcRefresh(cTable)
					cOrd := "00"
					For nX := 1 To Len(aIndices)
						cOrd := Soma1(cOrd,2)
						cOrdName := cTable+cOrd
						If (!TcCanOpen(cTable,cOrdName))
							INDEX ON &(ClearKey(aIndices[nX][1])) TO &(cOrdName)
	                	EndIf
					Next nX				
				Else
					If lBuildIndex
						CTreeDelIdx()
						cOrd := "00"
						For nX := 1 To Len(aIndices)
							cOrd     := Soma1(cOrd)
							cOrdName := cTable+cOrd+RetIndExt()
							INDEX ON &(aIndices[nX][1]) TAG &(cOrdName) TO &(FileNoExt(cTable))
						Next nX
					EndIf
				EndIf
				DbCloseArea()
			EndIf
			UnLockByName(cTable+cDriver,.F.,.F.,.T.)
		EndIf
	EndIf
	
// Abertura de Arquivos
	Use &(cTable) Alias &(cTable) SHARED NEW Via cDriver

	// Abertura indices
	If cDriver == "TOPCONN"
		cOrd := "00"
		For nX := 1 To Len(aIndices)
			cOrd := Soma1(cOrd,2)
			cOrdName := cTable+cOrd
			DbSetIndex(cOrdName)
			DbSetNickName(OrdName(nX),cOrdName)
		Next nX
	Else
		nX   := 1
		cOrd := "00"
		While (!Empty(OrdName(nX)))
			cOrdName := cTable+cOrd
			If (nX > Len(aIndices))
				ConOut("Index OF "+cTable+" Corrupted")
				Ms_Quit()
			EndIf
			DbSetNickName(OrdName(nX),cOrdName)
			nX++
		EndDo
	EndIf
	DbSetOrder(1)
Return(.T.)








/** ------------------------------------------------------------------------------------------
{Protheus.doc} VM010F1CompTab
Compara Tabela

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso: VXDM010 

------------------------------------------------------------------------------------------ **/
Static Function VM010F1CompTab(aTarget,aSource)

	Local nI		:= 0
	Local nPos		:= 0
	Local lUnlike	:= .F.
	Local nIntS, nIntT
	
	For nI := 1 To Len(aTarget)
		nPos := Ascan(aSource, {|x|AllTrim(x[1])==AllTrim(aTarget [nI][1])})
		If (nPos == 0)
			lUnlike	:= .T.
		Else
			nIntS := aSource[nPos,3]-aSource[nPos,4]
			nIntT := aTarget[ni,3]-aTarget[ni,4]
			If aSource[npos,2] != "N"
				nIntS := aSource[nPos,3]
			EndIf
			If aTarget[ni,2] != "N"
				nIntT := aTarget[ni,3]
			EndIf
			If (aSource [nPos][2] == aTarget[nI][2])
				If nIntT == nIntS
					If (aSource [nPos][4] <> aTarget[nI][4])
						lUnlike	:= .T.
					EndIf
				Else
					If (nIntS > nIntT)
					EndIf
					lUnlike	:= .T.
				EndIf
			Else
	            lUnlike	:= .T.
			EndIf
		EndIf
		If (lUnlike)
			Exit
		EndIf
	Next
	If (!lUnlike)
		For nI := 1 To Len(aSource)
			nPos := Ascan(aTarget, {|x|AllTrim(x[1])==AllTrim(aSource [nI][1])})
			If (nPos == 0)
				lUnLike := .T.
			EndIf
		Next
	EndIf

Return(lUnlike)






/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////






/** ------------------------------------------------------------------------------------------
{Protheus.doc} FIO8A99A
Define estrutura para tabela PRIMAF200A

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso:  

------------------------------------------------------------------------------------------ **/
Static Function FIO8A99A()

Local a10Fields 						:= {}
Local Lk1Next 								:= 0

For Lk1Next := 1 To Len(aIXB16_CamposTratados)
				//             01-Nome do Campo       												,02-Tipo Campo          												,03-Tamanho campo       												,04-Decimais Campo
				AADD(a10Fields, {aIXB16_CamposTratados[Lk1Next][07] ,aIXB16_CamposTratados[Lk1Next][03] ,aIXB16_CamposTratados[Lk1Next][04]	,aIXB16_CamposTratados[Lk1Next][05] })	
Next Lk1Next
AADD(a10Fields, {"A2_FILIAL" 																							,TAMSX3("A2_FILIAL")[3] 												,TAMSX3("A2_FILIAL")[1]													,TAMSX3("A2_FILIAL")[2] })	
AADD(a10Fields, {"A2_COD" 																										,TAMSX3("A2_COD")[3] 															,TAMSX3("A2_COD")[1]																,TAMSX3("A2_COD")[2] })	
AADD(a10Fields, {"A4_FILIAL" 																							,TAMSX3("A4_FILIAL")[3] 												,TAMSX3("A4_FILIAL")[1]													,TAMSX3("A4_FILIAL")[2] })	
AADD(a10Fields, {"A4_COD" 																										,TAMSX3("A4_COD")[3] 															,TAMSX3("A4_COD")[1]																,TAMSX3("A4_COD")[2] })	

Return(a10Fields)










						 
/** ------------------------------------------------------------------------------------------
{Protheus.doc} F110IncluiRegistro
Define estrutura para tabela PRIMAF200A

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso:  
------------------------------------------------------------------------------------------ **/						 
Static Function F110SA2IncluiRegistro() 

Local cQUERY 			:= ""
Local nLko						:= 0
Local	cOrigem			:= ""
Local	cDestino		:= ""
Local bCampo
LOCAL nOpcA 				:= 0
Local nFields
Local cPos01ORG_NAME			:= ""
Local nLko													:= 0

// Atualiza os campos virtualizados
dbSelectArea("PRIFIOSA2BASE")   
Reclock("PRIFIOSA2BASE",.T.)
///////////// GRAVA O CODIGO DO MATERIAL QUE É CHAVE /////////////////////////
PRIFIOSA2BASE->A2_FILIAL				:= SA2->A2_FILIAL
PRIFIOSA2BASE->A2_COD							:= SA2->A2_COD
For nLko			:= 1 To Len(aIXB16_CamposTratados)
				If Substr(aIXB16_CamposTratados[nLko][09],1,3) <> "F00"	
							Loop
				Endif
				// Aciona a função que processa a regra
				cDestino		:= "PRIFIOSA2BASE->" + AllTrim(aIXB16_CamposTratados[nLko][07]	)			 				
				cOrigem			:=  REGRA1010SA2(AllTrim(aIXB16_CamposTratados[nLko][08]),"SA2")
				&cDestino	:= cOrigem 
Next nLko									
dbSelectArea("PRIFIOSA2BASE")   
MsUnlock()		

Return NIL








						 
/** ------------------------------------------------------------------------------------------
{Protheus.doc} F110IncluiRegistro
Define estrutura para tabela PRIMAF200A

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso:  
------------------------------------------------------------------------------------------ **/						 
Static Function F110SA4IncluiRegistro() 

Local cQUERY 			:= ""
Local nLko						:= 0
Local	cOrigem			:= ""
Local	cDestino		:= ""
Local bCampo
LOCAL nOpcA 				:= 0
Local nFields
Local cPos01ORG_NAME			:= ""
Local nLko													:= 0

// Atualiza os campos virtualizados
dbSelectArea("PRIFIOSA2BASE")   
Reclock("PRIFIOSA2BASE",.T.)
///////////// GRAVA O CODIGO DO MATERIAL QUE É CHAVE /////////////////////////
PRIFIOSA2BASE->A4_FILIAL				:= SA4->A4_FILIAL
PRIFIOSA2BASE->A4_COD							:= SA4->A4_COD
For nLko			:= 1 To Len(aIXB16_CamposTratados)
				If Substr(aIXB16_CamposTratados[nLko][09],1,3) <> "F00"	
							Loop
				Endif
				// Aciona a função que processa a regra
				cDestino		:= "PRIFIOSA2BASE->" + AllTrim(aIXB16_CamposTratados[nLko][07]	)			 				
				cOrigem			:=  REGRA1010SA2(AllTrim(aIXB16_CamposTratados[nLko][08]),"SA4")				
				&cDestino	:= cOrigem 
Next nLko									
dbSelectArea("PRIFIOSA2BASE")   
MsUnlock()		

Return NIL








						 
/** ------------------------------------------------------------------------------------------
{Protheus.doc} F110IncluiRegistro
Retorna informação de Bancos

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso:  
------------------------------------------------------------------------------------------ **/						 
Static Function F01BANCO(cParo1BancoCodigo,cPar02Agencia,cPar03CampoRet)

Local cRetorno					:= ""
Local cQUERY 						:= ""

cQUERY := " SELECT  *   "
cQUERY := cQUERY + " FROM TBAUXLO_TAB_BACEN "
cQUERY := cQUERY + " WHERE  D_E_L_E_T_  <> '*'   "
cQUERY := cQUERY + " AND BCNUMBANCO='"+cParo1BancoCodigo+"'   "
cQuery:=ChangeQuery(cQuery)
TcQuery cQuery ALIAS BANCOX NEW
dBSelectArea('BANCOX')
dbGotop()
If !eof()
			cRetorno					:= UPPER(BANCOX->BCNOMEBANC)  
Endif

dBSelectArea('BANCOX')
BANCOX->(DbCloseArea())

dbSelectArea("PRIFIOSA2BASE")   
Return(cRetorno) 
									
									
														




						 
/** ------------------------------------------------------------------------------------------
{Protheus.doc} F110IncluiRegistro
Retorna informação de Bancos

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso:  
------------------------------------------------------------------------------------------ **/						 
Static Function F011BANCO(cParo1BancoCodigo,cPar02Agencia,cPar03CampoRet)

Local cRetorno					:= ""
Local cQUERY 						:= ""


cQUERY := " SELECT  *   "
cQUERY := cQUERY + " FROM TBAUXLO_TAB_BACEN "
cQUERY := cQUERY + " WHERE  D_E_L_E_T_  <> '*'   "
cQUERY := cQUERY + " AND BCNUMBANCO='"+cParo1BancoCodigo+"'   "
cQuery:=ChangeQuery(cQuery)
TcQuery cQuery ALIAS BANCOX NEW
dBSelectArea('BANCOX')
dbGotop()
While !eof()
						If AllTrim(BANCOX->BCCDCOMPAG) = AllTrim(cPar02Agencia) 
									cRetorno					:= UPPER(AllTrim(BANCOX->BCNOMEAGEN))  
									Exit
						Endif			
						dbskip()
Enddo 

dBSelectArea('BANCOX')
BANCOX->(DbCloseArea())

dbSelectArea("PRIFIOSA2BASE")   
Return(cRetorno) 
									
									
														











Static Function F288TIPO_ESTABELECIMENTO()

Local cPos02TIPO_ESTABELECIMENTO						:= ""
Local cPos03TIPO_FORNECEDOR		:= "" 

/*
[19:13:13] AsGa_Luciano de Oliveira: REGRA_2
Qndo o fornecedor for classificado coluna I  for do tipo  de Estabelecimento - AUTORIDADE FISCAL  
 Coluna C - TIPO_FORNECEDOR - "TAXAUTHORITY"
[19:16:22] AsGa_Luciano de Oliveira: REGRA_3
*/

DBSelectArea("PRIFIOSA2BASE")		
dbGotop()
While !eof()

						For nLko			:= 1 To Len(aIXB16_CamposTratados)
										If AllTrim(aIXB16_CamposTratados[nLko][08])	= "TIPO_ESTABELECIMENTO"
													cPos02TIPO_ESTABELECIMENTO			:= AllTrim(aIXB16_CamposTratados[nLko][07]	)
													EXIT
										Endif
						Next nLko

						For nLko			:= 1 To Len(aIXB16_CamposTratados)
										If AllTrim(aIXB16_CamposTratados[nLko][08])	= "TIPO_FORNECEDOR"
													cPos03TIPO_FORNECEDOR			:= AllTrim(aIXB16_CamposTratados[nLko][07]	)
													EXIT
										Endif
						Next nLko

						cPos02TIPO_ESTABELECIMENTO									:= "PRIFIOSA2BASE->" +  cPos02TIPO_ESTABELECIMENTO
						cPos03TIPO_FORNECEDOR					:= "PRIFIOSA2BASE->" +  cPos03TIPO_FORNECEDOR
						
						If &cPos02TIPO_ESTABELECIMENTO	= "AUTORIDADE FISCAL"
									Reclock("PRIFIOSA2BASE",.F.)
									&cPos03TIPO_FORNECEDOR		:= "TAXAUTHORITY"
									MsUnlock()		
						Endif
						dbSkip()
Enddo
									
DBSelectArea("PRIFIOSA2BASE")		
dbGotop()
Return NIL
						








Static Function F289ESTADO()

Local cPos02ESTADO						:= ""
Local cPos03CNPJ4							:= "" 
Local cPos04CNPJ2							:= "" 

/*
REGRA_4
Qndo o Fornecedor for EX  		(ESTADO)
Coluna F     CNPJ4 : "001" 	(CNPJ4)
Coluna G    	CNPJ2   "01"			(CNPJ2)
[19:28:00] Paulo Melo Prima: ok
[19:31:34] AsGa_Luciano de Oliveira: Tenho um problema com a descrição das informações Coluna A

*/

DBSelectArea("PRIFIOSA2BASE")		
dbGotop()
While !eof()

						For nLko			:= 1 To Len(aIXB16_CamposTratados)
										If AllTrim(aIXB16_CamposTratados[nLko][08])	= "ESTADO"
													cPos02ESTADO			:= AllTrim(aIXB16_CamposTratados[nLko][07]	)
													EXIT
										Endif
						Next nLko

						For nLko			:= 1 To Len(aIXB16_CamposTratados)
										If AllTrim(aIXB16_CamposTratados[nLko][08])	= "CNPJ4"
													cPos03CNPJ4			:= AllTrim(aIXB16_CamposTratados[nLko][07]	)
													EXIT
										Endif
						Next nLko
						
						
						For nLko			:= 1 To Len(aIXB16_CamposTratados)
										If AllTrim(aIXB16_CamposTratados[nLko][08])	= "CNPJ2"
													cPos03CNPJ2			:= AllTrim(aIXB16_CamposTratados[nLko][07]	)
													EXIT
										Endif
						Next nLko						
						

						cPos02ESTADO									:= "PRIFIOSA2BASE->" +  cPos02ESTADO
						cPos03CNPJ4										:= "PRIFIOSA2BASE->" +  cPos03CNPJ4
						cPos04CNPJ2										:= "PRIFIOSA2BASE->" +  cPos04CNPJ2						
						
						If &cPos02ESTADO	= "EX"
									Reclock("PRIFIOSA2BASE",.F.)
									&cPos03CNPJ4		:= "001"
									&cPos03CNPJ4		:= "01"									
									MsUnlock()		
						Endif
						dbSkip()
Enddo
									
DBSelectArea("PRIFIOSA2BASE")		
dbGotop()
Return NIL
						






















/*


OK-FEITO-[19:09:49] AsGa_Luciano de Oliveira: No layout de  fornecedor  colocar a seguinte regra se o fornecedor for diferente de EX e o CNPJ estiver em branco não deverá vinr no relatório

OK-FEITO-Coluna M -> CIDADE - Olhar para descrição do Municipio na tabela SPED
[19:17:06] AsGa_Luciano de Oliveira: Oiiiii pode falar ?
[19:24:16] AsGa_Luciano de Oliveira: _________________________________

OK-FEITO-[19:13:13] AsGa_Luciano de Oliveira: REGRA_2
Qndo o fornecedor for classificado coluna I  for do tipo  de Estabelecimento - AUTORIDADE FISCAL  
 Coluna C - TIPO_FORNECEDOR - "TAXAUTHORITY"
[19:16:22] AsGa_Luciano de Oliveira: REGRA_3


OK-FEITO-REGRA_4
Qndo o Fornecedor for EX 
Coluna F     CNPJ4 : "001"
Coluna G    CNPJ2   "01"
[19:28:00] Paulo Melo Prima: ok
[19:31:34] AsGa_Luciano de Oliveira: Tenho um problema com a descrição das informações Coluna A


Tenho o fornecedor que possui o mesmo CNPJ Raiz, mas estão com descrição diferentes , como resolver isto ?
[19:33:11] Paulo Melo Prima: Cite um código de fornecedor CNPJ raiz igual
[19:35:05] AsGa_Luciano de Oliveira: Linha 2 e 3

*/









/** ------------------------------------------------------------------------------------------
{Protheus.doc} F110IncluiRegistro
Retorna informação de Bancos

@param: Nil
@author: Prima - Paulo Melo
@since: 01/01/2015
@version:  P01A
@Uso:  
------------------------------------------------------------------------------------------ **/						 
Static Function F011BlimpaString(cParo1String)

Local cRetorno					:= ""
Local cQUERY 						:= ""
Local cFrase							:= ""

/*

cFrase	:= STRTRAN(cParo1String, ".", "") 
cFrase	:= STRTRAN(cFrase, "-", "") 
cFrase	:= STRTRAN(cFrase, "_", "") 
cFrase	:= STRTRAN(cFrase, "(", "") 
cFrase	:= STRTRAN(cFrase, ")", "") 
STRTRAN(cParo1String, "/", "") 
STRTRAN(cParo1String, "\", "") 
cFrase	:= STRTRAN(cFrase, " ", "") 
cRetorno	:= cFrase

Return(cRetorno) 

*/




















































//-------------------------------------------------------------------
/*/{Protheus.doc} 
CUSTOM 
PPB - Processo ProdutiVO Basico 

Gera tabela temporaria com todos os produtos PAI contidos na tabela SZ9
Gera Estrutura de Materiais do PAI

          
@param: Nil
@author    Paulo Melo - Prima Soluções Precisas em Gestão Empresarial
@version   1.1
@since     13/03/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Gera120FileTemporarios()

Local aCampos 										:= {}
Local aMod7Tab 		:= {}
Local cAlias  										:= ""
Local cAliasArq 								:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno										:= {}

////////////////////////////////////////////////////////////
// Gera estrutura temporario para SG1																					//
////////////////////////////////////////////////////////////
aCampos 			:= {}		// SG1->( dbStruct() )
cAlias  			:= ""
Lk1Next 			:= 0
cAliasArq 	:= GetNextAlias()	    // Gera alias para a tabela temporaria

AADD(aMod7Tab,  {"LINHA2017"  	,"C"																				,200																					,0				})	// B1_PPB13 PARA ANO DE 2017
AADD(aMod7Tab,  {"LINHA2018"  	,"C"																				,200																					,0				})	// B1_PPB13 PARA ANO DE 2018


AADD(aMod7Tab,  {"B1_PPB13"  		,"C"																					,010																					,0				})	// B1_PPB13 PARA ANO DE 2017
AADD(aMod7Tab,  {"B1_PPB14"  		,"C"																					,010																					,0				})	// B1_PPB14 PARA ANO DE 2018
AADD(aMod7Tab,  {"B1_COD" 	 			,TAMSX3("B1_COD")[3]				,TAMSX3("B1_COD")[1]					,TAMSX3("B1_COD")[2] 								})	


For Lk1Next := 1 To Len(aMod7Tab)
				//             01-Nome do Campo             ,02-Tipo Campo                ,03-Tamanho campo    									,04-Decimais Campo
				AADD(aCampos, {aMod7Tab[Lk1Next][01] ,aMod7Tab[Lk1Next][02] ,aMod7Tab[Lk1Next][03]	,aMod7Tab[Lk1Next][04] })	
Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF
DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"Mod7Tab")
DBSelectArea("Mod7Tab")

//cChave := "B1_COD"
//Mod7Tab->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))

Return Nil


/*
 Tabela 3 campo Número da Página do Registro de Inventário.
 Sera criado 2 campos no Cadastro do Material aba PPB. Campo Modelo7 2017 Pagina e Modelo7 2018 Pagina
 
No cadastro de Material Aba PPB sera criado dois campos de Titulo Mod7 2017 Pagina e Mod7 2018 Pagina 
 
 
 
 B1_PPB13 PARA ANO DE 2017
 B1_PPB14 PARA ANO DE 2018
 */