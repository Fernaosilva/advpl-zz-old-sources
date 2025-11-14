#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R167
Atualizações referentes à melhoria - Leitura do código de barras do DANFE

@author TOTVS Protheus
@since  13/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R167()

Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[03] - Array com os dados SX3
//------------------------------------------------------------------------

TMS11R167Des()

TMS167SX1()
aRet[3] := TMS167SX3()

TMSAtuHlp()

Return( aRet )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS167SX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  13/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS167SX3()

Local aSX3      := {}
Local cOrdem		:= ""
Local cOrdemOld	:= ""

SX3->(DbSetOrder(1))
SX3->(MsSeek("DTC"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld	//Guarda o Ultima ordem

//
//  Campos Tabela DTC
//
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_NFEIDV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	44																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave NF-e'															, ; //X3_TITULO
	'Clave eFact'															, ; //X3_TITSPA
	'NFe Key'																, ; //X3_TITENG
	'Chave da NF-e SEFAZ'													, ; //X3_DESCRIC
	'Clave de la eFact y SEFAZ'												, ; //X3_DESCSPA
	'SEFAZ NFe Key'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'T050VldNFE()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(136) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'E'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP


Return aSX3

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS167SX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  13/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS167SX1()

Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aHelpPor	 := {}
Local aHelpEng := {}
Local aHelpSpa := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas -> TMS541        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aHelpPor, "Leitura da chave do DANFE")
Aadd( aHelpPor, "para preenchimento dos dados")
Aadd( aHelpPor, " da Nota Fiscal do Cliente.")
Aadd( aHelpSpa, "")
Aadd( aHelpEng, "")
PutSx1( "TMSA050", "01", "Inc.p/ leitura de cod barras?","","",;
"mv_ch0","C" ,1,0,1,"C","","","","","mv_par01","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

RestArea( aAreaDic )
RestArea( aArea )
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuHlp
Retorna a Descrição do Update

@author TOTVS Protheus
@since  13/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------

Static Function TMSAtuHlp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AAdd(aHlpPor, "Chave da Nota Fiscal Eletronica. ")
AAdd(aHlpPor, "Sera utilizada para carregar")
AAdd(aHlpPor, "informacoes da NF-e atraves do codigo de")
AAdd(aHlpPor, " barras.")

PutHelp( "PDTC_NFEIDV", aHlpPor, aHlpEng, aHlpSpa, .T. )

Return(.T.) 

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R167Des
Retorna a Descrição do Update

@author TOTVS Protheus
@since  13/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R167Des()

Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situacao para determinar se o Update ja foi executado
// aRet[04] - (C) Numero do Chamado / Numero do BOPS
// aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)
//------------------------------------------------------------------------
AAdd( aRet, 'TMS11R167' )
AAdd( aRet, 'Atualizações referentes à melhoria - Leitura do código de barras do DANFE' )
AAdd( aRet, T167VerSX3("DTC_NFEIDV")) 
AAdd( aRet, 'TQHZHK' )
AAdd( aRet, '' )

Return( aRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} T167VerSX3
Função para procurar se o campo existe no SX3 - dicionário de campos
Saber se update ja foi executado
@author ramon.prado

@since 17/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function T167VerSX3(cCampo)
Local aArea := getArea()
Local lRet := .F.

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If(SX3->(DbSeek(cCampo)),lRet:=.T., lRet:=.F.)   //se achar campo retorna .T., Senão retorna .F.

RestArea(aArea)
Return(lRet)