#include "Protheus.ch"
#include "GEUP7TO8.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GEUp7to8 ºAutor  ³ Gustavo Henrique   º Data ³  01/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Conversao da base de dados do GE da versao 6.09 para 7.10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GeUp7to8()

local nCont		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza data de prova por processo seletivo e fase do local ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAI->( dbGoTop() )
JAI->( dbEval( { || nCont ++ } ) )
JAI->( dbGoTop() )

UpdSet01( nCont )

JA9->( dbSetOrder( 1 ) )

do while JAI->( ! EoF() )
                
	UpdInc01( STR0001 + CRLF + STR0002 + RTrim( JAI->JAI_CODIGO ) )
                                                                                           
	while JA9->( dbSeek( xFilial( "JA9" ) + JAI->JAI_CODIGO + JAI->JAI_FASE + Space( 08 ) ) )
	
		if Empty( JA9->JA9_DTNOR )
			RecLock( "JA9", .F. )
			JA9->JA9_DTNOR := JAI->JAI_DTNOR
			JA9->( MsUnlock() )
		endif                      

	enddo

	JAI->( dbSkip() )     

enddo
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza dados de local, data e gabarito da tabela de Candidatos x Fase x Local ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCont := 0

JA1->( dbSetOrder( 1 ) )

JAV->( dbGoTop() )
JAV->( dbEval( { || nCont ++ } ) )
JAV->( dbGoTop() )

UpdSet01( nCont )

do while JAV->( ! EoF() )

	JA1->( dbSeek( xFilial("JA1") + JAV->JAV_CODCAN ) )

	UpdInc01( STR0003 + CRLF + STR0004 + RTrim( JA1->JA1_CODINS ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Soh grava se os campos de data da prova, gabarito e local estiverem em branco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if JAI->( dbSeek( xFilial("JAI") + JAV->JAV_CODPRO + JAV->JAV_CODFAS ) ) .And.;
		Empty( JAV->( DtoS(JAV_DTFASE) + JAV_CODGAB + JAV_CODLOC ) )
	
		RecLock( "JAV", .F. )
		JAV->JAV_DTFASE := JAI->JAI_DTNOR
		JAV->JAV_CODGAB := JAI->JAI_CODGAB
		JAV->JAV_CODLOC := JA1->JA1_LOCAL
		JAV->JAV_CODPRE := JA1->JA1_CODPRE
		JAV->JAV_ANDAR  := JA1->JA1_CODAND
		JAV->JAV_CODSAL := JA1->JA1_CODSAL
		JAV->( MsUnlock() )
		
	endif

	JAV->( dbSkip() )

enddo

Return( .T. )