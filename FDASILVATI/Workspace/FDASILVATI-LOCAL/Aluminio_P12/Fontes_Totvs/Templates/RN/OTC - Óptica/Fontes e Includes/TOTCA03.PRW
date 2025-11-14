#INCLUDE "TOTCA03.CH"
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCA03    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Monitor para a confirmacao da saida de lentes/blocos do  º±±
±±º           º laboratorio.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCA03()  

Private _cTM001   := SuperGetMv('MV_TM001')  // Sem baixa de Estoque (Verde)
Private _cTM006   := SuperGetMv('MV_TM006')  // Situacao de Pendencia  (Cinza)
Private _cTM007   := SuperGetMv('MV_TM007')  // Situacao de Surfassagem (Branco)
Private _cTM009   := SuperGetMv('MV_TM009')  // Situacao de Cancelamento de inclusao por Erro(Laranja)

Private _aCores	  := {}
Private _aLegenda := {}
Private _aCampos  := {}
Private aRotina   := {}

//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// Determina cores para cada status
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\

_aCores := {	{'EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase', "BR_MARROM" }, ;
				{'LF5_TM=SuperGetMv("MV_TM001")',"BR_VERDE"   },;
				{'LF5_TM>=SuperGetMv("MV_TM002").AND.LF5_TM<=SuperGetMv("MV_TM003") ',"BR_VERMELHO"},; 
				{'LF5_TM>=SuperGetMv("MV_TM004").AND.LF5_TM<=SuperGetMv("MV_TM005") ',"BR_PRETO"},;
				{'LF5_TM=SuperGetMv("MV_TM006")',"BR_CINZA"   },;
				{'LF5_TM=SuperGetMv("MV_TM007")',"BR_BRANCO"  },;
				{'LF5_TM=SuperGetMv("MV_TM009")',"BR_LARANJA" } }

//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// Descricao que aparece na legenda
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
 _aLegenda := {	{"BR_VERMELHO",STR0004   },; //"OS Baixada via NORMAL"
				{"BR_PRETO"   ,STR0001   },; //"OS Baixada via ERRO"
				{"BR_CINZA"   ,STR0007   },; //"OS Pendente"
				{"BR_BRANCO"  ,STR0008   },; //"OS Surfassagem"
				{"BR_LARANJA" ,STR0035   },; //"OS Cancelamento por Incluir por Erro"
   			    {"BR_MARROM"  ,STR0036   },; //"OS Vencida"
				{"ENABLE"     ,STR0009   } } //"OS Sem Baixa"


//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// Campos utilizados no browse
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
_aCampos := {	{"S"    ,"LF5_MOT"		},;
				{STR0010,"LF5_TM"		},; //"Mov"
				{STR0011,"LF5_MSFIL"	},; //"Filial"
				{STR0012,"LF5_EMISSA" 	},; //"Emissao"
				{STR0013,"LF5_NUMSER" 	},; //"Orc/Item/Gen"
				{STR0014,"LF5_CV"		},; //"Num CV "
				{STR0015,"LF5_LAB"		},; //"Lab"
				{STR0016,"LF5_QUANT"	},; //"Qtde"
				{STR0017,"LF5_REF"		},; //"Referencia"
				{STR0018,"LF5_COD"		},; //"Codigo"
				{STR0019,"LF5_TIPO"		},; //"Tipo"
				{STR0020,"LF5_DOC"		},; //"Num Doc"
				{STR0021,"LF5_LOCALI" 	},; //"Data Mov"
				{STR0022,"LF5_LOTECT" 	},; //"Rec/Olho"
				{STR0023,"LF5_CODORI"	},; //"Codigo Ori"
				{STR0024,"LF5_REFORI"	},; //"Refer Ori"
				{STR0025,"LF5_LOG"		} } //"Dt/Hr/Us Mov"

//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// Opcoes disponiveis no menu
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// Seleciona as movimentacoes de estoque
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
dbSelectArea('LF5')
dbSetOrder(6)
Set Filter to ALLTRIM(LF5_FILIAL)=ALLTRIM(SM0->M0_CODFIL)
dbSeek(xFilial('LF5')+DTOS(dDataBase))

cCadastro := STR0031 //"Saida de LENTES/BLOCOS do Laboratorio"

mBrowse(01,01,30,70,"LF5",_aCampos,,,,,_aCores)
dbselectArea('LF5')
dbCloseArea()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ MenuDef  ³ Autor ³ Conrado Q. Gomes      ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definição do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTCA03                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
	Local aRotina := {	{STR0026	,'AxPesqui()'					,0	,1	,0	,.F.	}	,;	//"Pesquisar"
		            	{STR0027	,'T_VerRec(LF5->LF5_LOTECT)'	,0	,2	,0	,.F.	}	,;	//"Ver Receita"
		            	{STR0028	,'T_CF1()'						,0	,2	,0	,.T.	}	,;	//"Lab Concluido"
		            	{STR0029	,'T_CF2()'						,0	,2	,0	,.T.	}	,;	//"Cancelar Lab"
		            	{STR0030	,'T_LegVenda(_aLegenda)'		,0	,2	,0	,.F.	}	}	//"Legenda"
Return(aRotina)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funções de atalho pois o MenuFuncional não permite itens³
//³com parâmetros.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Template Function CF1() ; T_ConfLab( 1 ) ; Return(.T.)
Template Function CF2() ; T_ConfLab( 2 ) ; Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º ConfLab    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Confirmacao da saida de lentes/blocos                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function ConfLab(nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloqueia orcamento vencido 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase
	MsgStop(STR0037) //"Esta ação não pode ser executada. O orçamento referente esta OS está vencido"                                                                                                                                                                                                                                                                                                                                                                                                                                      
	Return
EndIf

//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// CONFIRMAR saida
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
If nOpc = 1
	If LF5->LF5_LAB=='OK'
		MsgBox(STR0032) //'Lente/Bloco ja saiu do laboratorio!'
	Elseif LF5->LF5_TM$(_cTM001,_cTM006,_cTM007)
		MsgBox(STR0033) //'Lente/Bloco nao foi baixado pelo estoque de lentes!'
	Else
		RecLock('LF5',.F.)
		LF5->LF5_LAB  := 'OK'
		LF5->LF5_HORA := Substr(Time(),1,5)
		LF5->LF5_DATA := dDATABASE
		MsUnlock()
		DbCommit()
	Endif
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// CANCELAR saida
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
ElseIf nOpc == 2
	If LF5->LF5_LAB<>'OK'
		MsgBox(STR0034) //'Lente/Bloco ainda nao saiu do laboratorio!'
	Else
		RecLock('LF5',.F.)
		LF5->LF5_LAB  := ''
		LF5->LF5_HORA := ''
		LF5->LF5_DATA := CTOD('')
		MsUnlock()
		DbCommit()
	Endif
Endif

Return
