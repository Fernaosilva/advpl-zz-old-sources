#Include "PROTHEUS.CH"   


/*ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณCV1BYCT2  ณ Autor ณRodrigo Lima           ณ Data ณ01/11/07  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Atualizacao da tabela CV1                 				     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SigaCTB                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function CV1BYCT2() 

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualiza็ใo dos Arquivos CV2 e CV1 ? Esta rotina deve ser utilizada em modo exclusivo ! Fa็a um backup das tabelas CV2 e CV1 antes da atualiza็ใo para eventuais falhas de atualiza็ใo !", "Aten็ใo")


DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE "Atualiza็ใo dos Arquivos CV2 e CV1"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| PrCV1CT2(@lEnd)},"Processando","Aguarde , processando prepara็ใo dos arquivos",.F.), FechaTela()) , oMainWnd:End())

Return     

/*                  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPrCV1CT2     ณ Autor ณRodrigo Lima           ณ Data ณ01/11/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de processamento da gravacao dos arquivos              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao Contabilidade Gerencial                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrCV1CT2(lEnd)
Local nRecno   := 0  
	
conout( 'Iniciando o processo de atualiza็ใo de base' )
 
If ! OpenSM0Cv1()
	conout( 'Erro na abertura do SM0' )
	Return .F.
Endif

dbSelectArea("SM0")
dbGotop()
While SM0->(!Eof())
	nRecno := SM0->(Recno())

	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

	conout( 'Executando a rotina de atualiza็ใo do CV1' )
	conout( 'Empresa : ' + SM0->M0_CODIGO + '/' + SM0->M0_CODFIL )
   
 	ATCV1BYCT2()

	RpcClearEnv()
	OpenSm0Excl()

	SM0->(DbGoTo(nRecno))
	SM0->( DbSkip() )

EndDo
conout( 'Finalizando o processo de atualiza็ใo de base' )
MsgAlert("Atualizacao efetivada com sucesso!")
MsgAlert("ATENวรO!!!! EXECUTE A ROTINA DE REPROCESSAMENTO PARA O ACERTO DOS SALDOS !!!")

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATCV1BYCT2บAutor  ณRodrigo Lima        บ Data ณ  01/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca no CT2 os dados a serem gerados no CV1               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
 

Static Function ATCV1BYCT2() 

LOCAL   nRecno  


dBSelectArea("CV1")
DbSetOrder(1)
		
dBSelectArea("CV2")
DbSetOrder(1)

dBSelectArea("CT2") 
                   

CT2->(DbSetOrder(1)		)
CT2->(DbGoTop() ) 



Do While CT2->( ! Eof()     )
   
   nRecno := CT2->( recno() ) 
   		
   	If CT2->CT2_TPSALD == "0"	
         
       AJUSTCTG()
       grava_orc(CT2->CT2_DEBITO, CT2->CT2_CREDITO, CT2->CT2_VALOR, CT2->CT2_DC, CT2->CT2_CCD , CT2->CT2_CCC , CT2->CT2_ITEMD , CT2->CT2_ITEMC , CT2->CT2_CLVLDB , CT2->CT2_CLVLCR  )    
       
		 Endif
		 
   CT2->( dbgoto( nRecno ) )

	CT2->(DbSkip())

Enddo
           		
Return

  

/*                                                       S
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAJUSTCTG  บAutor  ณMicrosiga           บ Data ณ  01/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  

Static Function AJUSTCTG( cMoeda, dData )

LOCAL aRet         := {}

dData  := CT2->CT2_DATA
cMoeda := ""

dbSelectArea("CTO")
dbSetOrder(1)
If MsSeek(xFilial("CTO")+cMoeda)

dbSelectArea("CTE")
dbSetOrder(1)    
	If MsSeek(xFilial()+cMoeda)
		While !Eof() .And. CTE_FILIAL == xFilial() .And. CTE->CTE_MOEDA == cMoeda
			
			// Localiza os periodos para a moeda
			dbSelectArea("CTG")
			dbSetOrder(1)
			MsSeek(xFilial()+CTE->CTE_CALEND)
			While 	CTG->(!Eof()) .AND. CTG->CTG_FILIAL == xFilial("CTG") .AND. CTG->CTG_CALEND == CTE->CTE_CALEND
						         
			
			   // Se estiver dentro do periodo solicitado
          	If dData >= CTG->CTG_DTINI .AND. dData <= CTG->CTG_DTFIM 
          	
          	// Adiciona os periodos na matriz de retorno
					Aadd( aRet, { 	CTG->CTG_DTINI, CTG->CTG_DTFIM, CTG->CTG_EXERC, CTG->CTG_STATUS } )
								           
				Endif	
         Enddo
      Enddo   
   Endif
Endif

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณgrava_orc บAutor  ณRodrigo Lima        บ Data ณ  01/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava as informacoes contidas no CT2 para o CV1            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function grava_orc(cContaD, cContaC, nValor, cTipo, cCustoD, cCustoC, cItemD, cItemC, cClVlD, cClVlC)      

Local nX := 0
Default cContaD := ""
Default cContaC := "" 
Default cCustoD := ""
Default cCustoC := ""
Default cItemD  := ""
Default cItemC  := ""
Default cClVlD  := ""
Default cClVlC  := ""

	

If !Empty(cContaD) .AND. !Empty(cContaC)       // SE LANCAMENTO FOR PARTIDA DOBRADA
	RecLock( "CV2" , .T. )  
	For nX := 2 to VAL(cTipo)
		RecLock( "CV1" , .T. )
		CV2->CV2_FILIAL	:=	CTG->CTG_FILIAL
		CV2->CV2_ORCMTO	:= GetSX8Num("CV2","CV2_ORCMTO")
		CV2->CV2_DESCRI	:= "Acerto do Orcamento"
		CV2->CV2_STATUS	:= CTG->CTG_STATUS
		CV2->CV2_CALEND	:= CTG->CTG_CALEND
		CV2->CV2_MOEDA		:= CTO->CTO_MOEDA
		CV2->CV2_REVISA	:= "001"
		CV1->CV1_FILIAL	:= CV2->CV2_FILIAL
		CV1->CV1_ORCMTO	:= CV2->CV2_ORCMTO
		CV1->CV1_DESCRI	:= CV2->CV2_DESCRI
		CV1->CV1_STATUS	:= CV2->CV2_STATUS
		CV1->CV1_CALEND	:= CV2->CV2_CALEND
		CV1->CV1_MOEDA	   := CV2->CV2_MOEDA
      CV1->CV1_PERIOD	:= CTG->CTG_PERIOD
      CV1->CV1_DTINI		:= CTG->CTG_DTINI
      CV1->CV1_DTFIM		:= CTG->CTG_DTFIM		
		IF NX == 2
			CV1->CV1_CT1INI	:= cContaD
			CV1->CV1_CT1FIM	:=cContaD
			CV1->CV1_CTTINI   := cCustoD
			CV1->CV1_CTTFIM   := cCustoD
			CV1->CV1_CTDINI   := cItemD
			CV1->CV1_CTDFIM   := cItemD
			CV1->CV1_CTHINI   := cClVlD
			CV1->CV1_CTHFIM   := cClVlD			
		ELSE
			CV1->CV1_CT1INI	:= cContaC
			CV1->CV1_CT1FIM	:=cContaC 
			CV1->CV1_CTTINI   := cCustoC
			CV1->CV1_CTTFIM   := cCustoC
			CV1->CV1_CTDINI   := cItemC
			CV1->CV1_CTDFIM   := cItemC
			CV1->CV1_CTHINI   := cClVlC
			CV1->CV1_CTHFIM   := cClVlC
		ENDIF
		CV1->CV1_VALOR		:= nValor
		
		CV1->(MsUnlock())
		
	Next NX
	
		CV2->(MsUnlock()) 
		
ELSEIF !Empty(cContaD)    // SE LANCAMENTO FOR DEBITO
	RecLock( "CV2" , .T. )  
	RecLock( "CV1" , .T. )  
	
	CV2->CV2_FILIAL	:=	CTG->CTG_FILIAL
	CV2->CV2_ORCMTO	:= GetSX8Num("CV2","CV2_ORCMTO")
	CV2->CV2_DESCRI	:= "Acerto do Orcamento"
	CV2->CV2_STATUS	:= CTG->CTG_STATUS
	CV2->CV2_CALEND	:= CTG->CTG_CALEND
	CV2->CV2_MOEDA		:= CTO->CTO_MOEDA
	CV2->CV2_REVISA	:= "001"
	CV1->CV1_FILIAL	:= CV2->CV2_FILIAL
	CV1->CV1_ORCMTO	:= CV2->CV2_ORCMTO
	CV1->CV1_DESCRI	:= CV2->CV2_DESCRI
	CV1->CV1_STATUS	:= CV2->CV2_STATUS
	CV1->CV1_CALEND	:= CV2->CV2_CALEND
	CV1->CV1_MOEDA	   := CV2->CV2_MOEDA
	CV1->CV1_CT1INI	:= cContaD
	CV1->CV1_CT1FIM	:=cContaD
	CV1->CV1_CTTINI   := cCustoD
	CV1->CV1_CTTFIM   := cCustoD    
	CV1->CV1_CTDINI   := cItemD
	CV1->CV1_CTDFIM   := cItemD
	CV1->CV1_CTHINI   := cClVlD
	CV1->CV1_CTHFIM   := cClVlD
	CV1->CV1_VALOR		:= nValor
	CV1->CV1_PERIOD	:= CTG->CTG_PERIOD
   CV1->CV1_DTINI		:= CTG->CTG_DTINI
   CV1->CV1_DTFIM		:= CTG->CTG_DTFIM
	
	CV1->(MsUnlock()) 
	CV2->(MsUnlock()) 
ELSE           // SE LANCAMENTO FOR CREDITO             
	RecLock( "CV2" , .T. )  
	RecLock( "CV1" , .T. )  
	
	CV2->CV2_FILIAL	:=	CTG->CTG_FILIAL
	CV2->CV2_ORCMTO	:= GetSX8Num("CV2","CV2_ORCMTO")
	CV2->CV2_DESCRI	:= "Acerto do Orcamento"
	CV2->CV2_STATUS	:= CTG->CTG_STATUS
	CV2->CV2_CALEND	:= CTG->CTG_CALEND
	CV2->CV2_MOEDA		:= CTO->CTO_MOEDA
	CV2->CV2_REVISA	:= "001"
	CV1->CV1_FILIAL	:= CV2->CV2_FILIAL
	CV1->CV1_ORCMTO	:= CV2->CV2_ORCMTO
	CV1->CV1_DESCRI	:= CV2->CV2_DESCRI
	CV1->CV1_STATUS	:= CV2->CV2_STATUS
	CV1->CV1_CALEND	:= CV2->CV2_CALEND
	CV1->CV1_MOEDA	   := CV2->CV2_MOEDA
	CV1->CV1_CT1INI	:= cContaC
	CV1->CV1_CT1FIM	:=cContaC  
	CV1->CV1_CTTINI   := cCustoC
	CV1->CV1_CTTFIM   := cCustoC 
	CV1->CV1_CTDINI   := cItemC
	CV1->CV1_CTDFIM   := cItemC
	CV1->CV1_CTHINI   := cClVlC
	CV1->CV1_CTHFIM   := cClVlC
	CV1->CV1_VALOR		:= nValor
	CV1->CV1_PERIOD	:= CTG->CTG_PERIOD
   CV1->CV1_DTINI		:= CTG->CTG_DTINI
   CV1->CV1_DTFIM		:= CTG->CTG_DTFIM
	CV1->(MsUnlock()) 
	CV2->(MsUnlock()) 
endif
    
Return

  


                           
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณOpenSM0Ex  ณ Autor ณMicrosiga             ณ Data ณ01/11/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao                                                ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function OpenSM0CV1()

Local lOpen := .F. 
Local nLoop := 0 
Local cMsg	:= "Atualiza็ใo NรO efetivada!"

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( "Atencao !", "Nใo foi possํvel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
	If !lOpen
		MsgAlert(cMsg)
	Endif
EndIf                                 

Return(lOpen)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFechaTela บAutor  ณMicrosiga           บ Data ณ  01/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecutar o Retorno para fechar a tela de atualiza็ใo        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FechaTela()

RETURN oMainWnd:End()
/*
oMainWnd := nil
Return .T.
*/
    