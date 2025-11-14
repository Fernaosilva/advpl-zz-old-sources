#Include 'Protheus.ch'

Function M010restti(w_VALOR,w_SALDO,w_SERIE,w_STATUS,w_TIPO)

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI


//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()

do case
	CASE w_SALDO == w_VALOR .And. w_TIPO <> MVRECANT .And. w_SERIE <> "REN" .And. w_STATUS <> "B"	
		w_cor = 1
	CASE w_SALDO <> w_VALOR .And. w_TIPO <> MVRECANT .And. SE1->E1_SALDO > 0 .And. w_STATUS <> "B"	
		w_cor = 2
	CASE w_SALDO == 0 .And. w_STATUS <> "4"	
		w_cor = 3
	CASE w_SERIE == "REN" .And. w_SALDO <> 0
		w_cor = 4
	CASE w_SALDO == 0 .And. w_STATUS == "4"
		w_cor = 5
	CASE w_TIPO == MVRECANT .And. ROUND(w_SALDO,2) > 0
		w_cor = 6
	CASE w_STATUS == "B" .And. w_SALDO <> 0
		w_cor = 7
	OTHERWISE
		w_cor = 8
ENDCASE

Return(w_cor)

