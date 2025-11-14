#include "protheus.ch" 
#include "ACAA890.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA890   บAutor  ณRafael Rodrigues    บ Data ณ  03/Out/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o numero de chamada para os alunos.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA890()
Local nOpc	:= 0
Local lPerg	:= .F.
Local aSays	:= {}
Local aButtons := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

SX3->(dbSetOrder(2))
If JBE->(FieldPos("JBE_CHAMAD")) == 0 .or. SX3->(!dbSeek("JBS_CHAMAD")) .or. SX3->(!dbSeek("JCH_CHAMAD"))
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ*ฟ
	//ณOs campos referente ao numero de chamadas               ณ
	//ณ(JBE_CHAMAD, JBS_CHAMAD, JCH_CHAMAD)                    ณ
	//ณnใo foram encontrados no dicionแrio.                    ณ
	//ณNใo ้ necessแrio executar a rotina de Numero de Chamada.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ*ู
	Help("",1,"ACAA890_01")
	Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ajusta a SX1 															 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()

aAdd(aSays, STR0001)	//" Este programa irแ gerar os n๚meros de chamada dos alunos para "
aAdd(aSays, STR0002)	//" a ordena็ใo da lista de presen็a. "

aAdd( aButtons, { 5, .T., { || lPerg := Pergunte("ACA890",.T.) }})
aAdd( aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte("ACA890",.T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd( aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( STR0003, aSays, aButtons )	//"Atualiza็ใo do N๚mero de Chamada"

if nOpc <> 1
	Return nil
endif

Processa( {|| AC890Proc() } )

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC890Gera บAutor  ณRafael Rodrigues    บ Data ณ  03/Out/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe numero de chamada para os alunos de uma  บฑฑ
ฑฑบ          ณdeterminada turma. Tambem atualiza a numeracao quando       บฑฑ
ฑฑบ          ณsolicitado no quarto parametro, e recalcula desde o primeiroบฑฑ
ฑฑบ          ณquando solicitado no quinto parametro.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC890Proc()
Local cQuery
Local nTotal	:= 0
Local lAtualiza := .T.		

cQuery := "Select JBO_CODCUR, JBO_PERLET, JBO_HABILI, JBO_TURMA "
cQuery += "From "+RetSQLName("JBO")+" JBO "
cQuery += "Where JBO_FILIAL = '"+xFilial("JBO")+"' "
cQuery += "and D_E_L_E_T_ <> '*' "
cQuery += "and JBO_CODCUR between '"+mv_par01+"' and '"+mv_par02+"' "
cQuery += "and JBO_PERLET between '"+mv_par03+"' and '"+mv_par04+"' "
cQuery += "and JBO_HABILI between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery += "and JBO_TURMA  between '"+mv_par07+"' and '"+mv_par08+"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY890", .F., .F.)
QRY890->( dbGoTop() )
QRY890->( dbEval( {|| nTotal++ } ) )

ProcRegua( nTotal )

if nTotal == 0
	Aviso( STR0004, STR0005, {STR0006} )	//"Aviso"###"Nenhuma turma encontrada. Revise os parโmetros digitados."###"Ok"
else
	QRY890->( dbGoTop() )
	while QRY890->( !eof() )
		IncProc( STR0007 )	//"Numerando turmas..."
		
		If ExistBlock( "AC890GER" ) 
		 lAtualiza:=	ExecBlock( "AC890GER", .F., .F., {QRY890->JBO_CODCUR, QRY890->JBO_PERLET, QRY890->JBO_HABILI, QRY890->JBO_TURMA} )
		EndIf
		
		AC890Gera( QRY890->JBO_CODCUR, QRY890->JBO_PERLET, QRY890->JBO_HABILI, QRY890->JBO_TURMA, lAtualiza, mv_par09 == 1 )
		
		QRY890->( dbSkip() )
	end
	
	QRY890->( dbCloseArea() )
	
	Aviso( STR0008, STR0009 , {STR0006} ) //"Sucesso"###"Numera็ใo efetuada com sucesso."###"Ok"
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC890Gera บAutor  ณRafael Rodrigues    บ Data ณ  03/Out/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe numero de chamada para os alunos de uma  บฑฑ
ฑฑบ          ณdeterminada turma. Tambem atualiza a numeracao quando       บฑฑ
ฑฑบ          ณsolicitado no quarto parametro, e recalcula desde o primeiroบฑฑ
ฑฑบ          ณquando solicitado no quinto parametro.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC890Gera( cCodCur, cPerLet, cHabili, cTurma, lAtualiza, lGera )
Local aArea		:= GetArea()
Local lRet		:= .F.
Local cQuery	:= ""
Local aAlunos
Local nProximo
Local i

Default lAtualiza := .F.
Default lGera     := .F.

cQuery := "Select Max( JBE_CHAMAD ) ULTNUM "
cQuery += "From "+RetSQLName("JBE")+" JBE "
cQuery += "Where JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "and D_E_L_E_T_ <> '*' "
cQuery += "and JBE_CODCUR = '"+cCodCur+"' "
cQuery += "and JBE_PERLET = '"+cPerLet+"' "
cQuery += "and JBE_HABILI = '"+cHabili+"' "
cQuery += "and JBE_TURMA  = '"+cTurma +"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .F.)
QRY->( dbGoTop() )

if Empty( QRY->ULTNUM )
	lRet := .F.
endif

if lGera .or. ( lAtualiza .and. !Empty( QRY->ULTNUM ) )
	aAlunos := {}
	
	JBE->( dbSetOrder(2) )	//JBE_FILIAL+JBE_CODCUR+JBE_PERLET+JBE_TURMA
	JBE->( dbSeek( xFilial("JBE")+cCodCur+cPerLet+cHabili+cTurma ) )
	while JBE->( !eof() ) .and. JBE->( JBE_FILIAL+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) == xFilial("JBE")+cCodCur+cPerLet+cHabili+cTurma
		aAdd( aAlunos, { JBE->( Recno() ), Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA,"JA2_NOME"), JBE->JBE_CHAMAD } )
		JBE->( dbSkip() )
	end
	
	nProximo := if( Empty( QRY->ULTNUM ) .or. lGera, 1, Val( QRY->ULTNUM ) + 1 )
	aAlunos := aSort( aAlunos,,, {|x,y| x[2] < y[2]} )
	
	for i := 1 to len( aAlunos )
		JBE->( dbGoTo( aAlunos[i,1] ) )
		if lGera .or. Empty( JBE->JBE_CHAMAD )
			RecLock( "JBE", .F. )
			JBE->JBE_CHAMAD := StrZero( nProximo++, TamSX3("JBE_CHAMAD")[1] )
			JBE->( msUnlock() )
		endif
	next
	
	JBE->( dbSetOrder(1) )	//JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_TURMA
	
	lRet := .T.
endif

QRY->( dbCloseArea() )

RestArea( aArea )

Return lRet    



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AjustaSX1 บ Autor ณ Denis Dias        บ Data ณ  06/04/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ AjustaSX                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()
Local nTam := 0    

DbSelectArea("SX1")
DbSetOrder(1)
nTam:=Len(SX1->X1_GRUPO)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ  Ajusta X1_GSC para corrigir problemas na solicita็ใo de consulta                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX1->( dbSetOrder( 1 ) )
if SX1->( dbSeek( Padr("ACA890",nTam)+"01" ) ) .AND. SX1->X1_GSC <> "G"	 
	RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )
EndIf   
if SX1->( dbSeek( Padr("ACA890",nTam)+"02" ) ) .AND. SX1->X1_GSC <> "G"  
	RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )
EndIf
If SX1->( dbSeek( Padr("ACA890",nTam)+"03" ) ) .AND. SX1->X1_GSC <> "G"
    RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )   
EndIf
If SX1->( dbSeek( Padr("ACA890",nTam)+"04" ) ) .AND. SX1->X1_GSC <> "G"
    RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )
EndIf
If SX1->( dbSeek( Padr("ACA890",nTam)+"05" ) ) .AND. SX1->X1_GSC <> "G"
    RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )
EndIf
If SX1->( dbSeek( Padr("ACA890",nTam)+"06" ) ) .AND. SX1->X1_GSC <> "G"
    RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )
EndIf
If SX1->( dbSeek( Padr("ACA890",nTam)+"07" ) ) .AND. SX1->X1_GSC <> "G"
    RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )
EndIf
If SX1->( dbSeek( Padr("ACA890",nTam)+"08" ) ) .AND. SX1->X1_GSC <> "G"
    RecLock( "SX1", .F. )
	SX1->X1_GSC := "G"	
	SX1->( msUnlock() )
EndIf
If SX1->( dbSeek( Padr("ACA890",nTam)+"09" ) ) .AND. SX1->X1_GSC <> "C"
    RecLock( "SX1", .F. )
	SX1->X1_GSC := "C"	
	SX1->( msUnlock() )
endif

Return
