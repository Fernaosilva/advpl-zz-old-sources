#INCLUDE "UPDMNTCH.CH"
#Include "Protheus.ch"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define UPDVERSAO 2
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB5()
Update para atualização da sequência de tarefas da manutenção (ST5)

@author		Pedro Henrique Soares de Souza
@since		12/02/2014
@version	P11
@return		Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTB5()
	
	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNTB5INI()}
	Local nVersao := UPDVERSAO
	Local bFinish
	Local bVerEmp

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish, bVerEmp )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB5INI()
Altera campos de sequência e inclui índices que estavam sendo criados 
no MNTUTIL.

@author		Pedro Henrique Soares de Souza
@since		12/02/2014
@version	P11
@return		.T.
/*/
//---------------------------------------------------------------------
Static Function UPDMNTB5INI()
		
	aSX3		:= {}
	aSX3Alter	:= {}
	aSX2		:= {}
	aSX7		:= {}
	aSX9		:= {}
	aSIX		:= {}
	aSXB		:= {}
	aHelp		:= {}
	
	/*---------------------------------------------------------------------
	PREPARANDO SX2 
	---------------------------------------------------------------------*/ 
	aAdd(aSX2,{"ST5"})

	/*---------------------------------------------------------------------
	PREPARANDO SIX 
	---------------------------------------------------------------------*/ 
	aAdd(aSix,{"TS6","3","TS6_FILIAL+TS6_SERVIC"																,STR0428,STR0428,STR0428,"S","S"})	// "Serviço"
	aAdd(aSix,{"TSV","3","TSV_FILIAL+TSV_SERVIC"																,STR0429,STR0429,STR0429,"S","S"}) // "Serviço"
	aAdd(aSix,{"ST5","6","T5_FILIAL+T5_CODBEM+T5_SERVICO+T5_SEQRELA+STR(T5_SEQUENC,3,0)+T5_TAREFA"		,STR0430,STR0430,STR0430,"S","S"})	// "Bem + Serviço + Sequência + Ordem + Tarefa"
		
	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/
	aAdd(aSX3Alter,{"ST5","T5_SEQUENC","X3_USADO",X3_USADO_EMUSO})
	aAdd(aSX3Alter,{"ST5","T5_SEQUENC","X3_VISUAL","A"})
	
Return