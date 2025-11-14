#include "VDFM040.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
                                                                                                                                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VDFM040    ³ Autor ³ Totvs                    ³ Data ³ 19/11/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusão na Folha de Pagamento.                                    ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄ¿±±
±±³Programador   ³ Data   ³ PRJ/REQ-Chamado ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivia F.      ³19/11/13³PRJ. M_RH001     ³-GSP-Inclusão na Folha de Pagamento.        ³±± 
±±³              ³        ³REQ. 001851      ³                               	         ³±±
±±³              ³        ³                 ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


//------------------------------------------------------------------------------
/*{Protheus.doc} VDFM040
Inclusão na Folha de Pagamento.

@sample 	VDFM040()

@param

@return

@author	    Nivia Ferreira
@since		12/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDFM040()
Local cPendencia := .F.

If FwFldGet( 'REY_SITUAC' ) == '3'
	MsgInfo(STR0002, '')//'Candidato solicitou desistência temporária.'
	Return()
Endif

If FwFldGet( 'REY_SITUAC' ) == '4'
	MsgInfo(STR0003, '')//'Candidato solicitou desistência definitiva.'
	Return()
Endif

If !Empty(FwFldGet( 'REY_EXONER' ))
   MsgInfo(STR0004, '')//'Foi publicado a exoneração para esse candidato.'
   Return()
Endif

If Empty(FwFldGet( 'REY_NOMEAC' ))
	MsgInfo(STR0005, '')//'Não foi publicado a nomeação para esse candidato.'
	Return()
Endif

dbSelectArea("REY")
dbSetOrder(1)
dbSeek(FwxFilial("REY")+FwFldGet('REY_CPF')+FwFldGet('REZ_CODCON')+FwFldGet('REZ_CODFUN'))
If REY->REY_SITUAC == '5'
	MsgInfo(STR0001, '')//'Servidor ja Contratado.'
	Return()
Endif

cQuery  := "SELECT REZ_DTENTR "
cQuery  += " FROM " + RetSqlName( 'REZ' )
cQuery  += " WHERE D_E_L_E_T_ = ' ' "
cQuery  += " AND  REZ_CPF='"+    FwFldGet( 'REZ_CPF' )   +"'"
cQuery  += " AND  REZ_CODCON='"+ FwFldGet( 'REZ_CODCON' )+"'"
cQuery  += " AND  REZ_CODFUN='"+ FwFldGet( 'REZ_CODFUN' )+"'" 
cQuery  += " AND  REZ_DTENTR=' '"
dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB", .F., .T.)
dbSelectArea("TRB")
If !TRB->( EOF() )   
   cPendencia := .T.
Endif   
TRB->( dbCloseArea() )

dbSelectArea('SQG')
If cPendencia==.T.
   If MsgYesNo(STR0006) //'Não foram entregues todos os documentos. Deseja incluir na folha?')	   
	  VDF040Cnv()
   Endif	  
Else
	VDF040Cnv()
Endif	

Return NIL


//------------------------------------------------------------------------------
/*{Protheus.doc} VDF040Cnv
Transforma Curriculo em Funcionario.

@sample 	VDF040Cnv()

@param

@return

@author	    Nivia Ferreira
@since		12/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDF040Cnv()
Local aArea   	:= GetArea()	
Local cChave    := ''
Local cCmd      := ''
Local nInicial  := 0
Local nFinal    := 0
Local nMeio     := 0
Local I         := 0
Local cFileOpen := ""
Local cArquivo  := "VDFDEPA.INI"
Local _cArqquivo:= GetSrvProfString("StartPath","")+cArquivo
Local oModel 		:= FWModelActive()

Private cCurric := FwFldGet( 'SQG->QG_CURRIC' )
Private cMat	  := Space(06)
Private aDePara := {}
Private aDeParaR:= {}

cFileOpen :=_cArqquivo
If !File(cFileOpen)
	MsgInfo(STR0007 +_cArqquivo+ STR0008, '') //"Arquivo", " não localizado" 
	Return()
Endif

FT_FUSE(cFileOpen)         //ABRIR
FT_FGOTOP()                //PONTO NO TOPO

While !FT_FEOF()
	IncProc()
	cBuffer  := FT_FREADLN()
	nTamanho := Len( cBuffer )
	
	For I:=1 TO nTamanho
		
		If (AT("|",Substr(cBuffer,i,1))> 0)
			nFinal := I
		Endif
	Next
	
	aAdd(aDePara, { &(AllTrim(Subs(cBuffer, 1,nFinal-1))), AllTrim(Subs(cBuffer,nFinal+1,40))} )
	
	FT_FSKIP()
endDo
FT_FUSE()


If Gpea010Mnt( "SRA", Nil, 3, Nil, Nil, Nil, Nil )== 1
	
	Begin Transaction
	                                         

	dbSelectArea("RI6")
	dbSetOrder(3)
	If dbSeek(xFilial("RI6")+FwFldGet('REY_CPF'))
		While !RI6->(Eof()) .And. RI6->RI6_FILIAL=xFilial("RI6")  .And. RI6->RI6_CPF=FwFldGet('REY_CPF')
			If 	Empty(RI6_FILMAT) .And. Empty(RI6_MAT) 
				RecLock("RI6",.F.)
				RI6_FILMAT := SRA->RA_FILIAL
				RI6_MAT    := SRA->RA_MAT
				RI6->(MsUnLock())
			Endif	
			RI6->(dbSkip())			
		Enddo
	Endif 	              
	              
	dbSelectArea("SQG")
	dbSetOrder(3)
	If dbSeek(FwxFilial("SQG")+FwFldGet('REY_CPF'))
		RecLock("SQG",.F.)
		QG_FILMAT := SRA->RA_FILIAL
		QG_MAT    := SRA->RA_MAT
		QG_DEPTO  := SRA->RA_DEPTO
		QG_SITUAC := '002'
		SQG->(MsUnLock())
	Endif
	                                               
	dbSelectArea("REY")
	dbSetOrder(1)
	If dbSeek(FwxFilial("REY")+FwFldGet('REY_CPF')+FwFldGet('REZ_CODCON')+FwFldGet('REZ_CODFUN'))
		RecLock("REY",.F.)
		REY_EXERCI := SRA->RA_ADMISSA
		REY_DEPTO  := SRA->RA_DEPTO
		REY_SITUAC := '5'
		REY->(MsUnLock())
		
		//oModel:SetValue( 'REYDETAIL','REY_SITUAC', '5' )
		M->REY_SITUAC := '5'
	Endif
	
	 


   	//Grava RDZ/RD0
/*	EntUpdateRd0(	''		,;							//01 -> Codigo da Pessoa
					'SRA'	,;							//02 -> Entidade Relacionada
					xFilial("SRA")+GetMemVar("RA_MAT"),;	//03 -> Chave da Entidade
					1		,;							//04 -> Ordem
					SRA->( Recno() )		,;			//05 -> Recno da Entidade
					cEmpAnt,;							//06 -> Codigo da Empresa
					cFilAnt,;							//07 -> Codigo da Filial
					"1"		,;							//08 -> Conteudo para o RD0_TIPO "1"=Interno;"2"=Externo
					.F.		,;							//09 -> Se Atualiza as Entidades Relacionadas
					NIL		,;							//10 -> Array com as Entidades para o Before Update
					NIL) 								//11 -> Array com as Entidades para o Later Update
*/


	End Transaction
Endif	
	
RestArea(aArea)
Return NIL


//------------------------------------------------------------------------------
/*{Protheus.doc} VDF040DEPA
Preenche as Variaveis de Mem¢ria com Informacoes do Func.

@sample 	VDF040DEPA()

@param

@return

@author	    Nivia Ferreira
@since		13/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDF040DEPA()
Local aArea   	:= GetArea()
Local aAreaSRJ	:= SRJ->( GetArea() )
Local aAreaSQ3	:= SQ3->( GetArea() )
Local aAreaRB6	:= RB6->( GetArea() )
Local nX 			:= 0
Local cCatFunc  	:= ''

dbSelectArea("SRJ")
dbSetOrder(1)
If dbSeek(FwxFilial("SRJ")+FwFldGet('REY_CODFUN'))
	Iif( IsMemVar( "RA_CARGO"	), M->RA_CARGO	:= SRJ->RJ_CARGO ,)
	Iif( IsMemVar( "RA_DCARGO"	), M->RA_DCARGO	:= SRJ->RJ_DESC	 ,)
Endif

dbSelectArea("SQ3")
dbSetOrder(1)
If dbSeek(FwxFilial("SQ3")+SRJ->RJ_CARGO)
	If SQ3->Q3_CATEG=='3'
		cCatFunc := 'E'
	Else
		cCatFunc := SQ3->Q3_CATEG
	Endif
	
	Iif( IsMemVar( "RA_TABELA"	), M->RA_TABELA := SQ3->Q3_TABELA,)
	Iif( IsMemVar( "RA_TABFAIX"	), M->RA_TABFAIX:= SQ3->Q3_TABFAIX,)
	Iif( IsMemVar( "RA_TABNIVE"	), M->RA_TABNIVE:= SQ3->Q3_TABNIVE,)
	Iif( IsMemVar( "RA_TABNIVE"	), M->RA_TABNIVE:= SQ3->Q3_TABNIVE,)
	Iif( IsMemVar( "RA_CATFUNC"	), M->RA_CATFUNC:= cCatFunc,)  
	If cCatFunc='1' //Membros
	   Iif( IsMemVar( "RA_ADMISSA"	), M->RA_ADMISSA:= FwFldGet('REY_POSSE'),)	
	Endif
Endif
          

dbSelectArea("RB6")
dbSetOrder(1)
If dbSeek(FwxFilial("RB6")+SQ3->Q3_TABELA+SQ3->Q3_TABNIVE+SQ3->Q3_TABFAIX)
	Iif( IsMemVar( "RA_SALARIO"	), M->RA_SALARIO:= RB6->RB6_VALOR,)
Endif

dbSelectArea('SRA')
For nX:=1 TO len(aDePara)
	&(aDePara[nX,2]) := aDePara[nX,1]
Next nX

RestArea( aAreaSRJ )
RestArea( aAreaSQ3 )
RestArea( aAreaRB6 )
RestArea(aArea)
Return