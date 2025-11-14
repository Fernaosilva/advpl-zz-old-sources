#include "rwmake.ch"
#include "COLORS.CH"
#include "FONT.CH"
#include "FOLDER.CH"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA17  ºAutor  ³Carlos A. Gomes Jr. º Data ³  09/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetivacao da Quitacao das Parcelas                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYINVA18(_nOpcao,_cProposta,_cContrato)
Local x:=0,y:=0
Local oDlg18
Local aSalvAmb := GetArea()

Private nMulta := 0
Private nJuros := 0

Private	oLbx
Private cTitulo 		:= "Efetiva Quitacao do Contrato."
Private aVetor			:= {}
Private	aTitulo 		:= {}
Private _cPrefixo 		:= space(3)
Private _bFlagE1 		:= .T.
Private _cParcAlteradas	:= space(250)
Private _bFlagZ7 		:= .F.                       

Private _ntResiduo		:= 0
Private _ntResiduoP		:= 0
Private _ntResiduoJ		:= 0
Private _ntParcela 		:= 0
Private _ntPenalidade	:= 0
Private _ntDesconto		:= 0
Private _ntNegociado	:= 0

Private _cBanco  		:= space(3) 
Private _cAgencia		:= space(5) 
Private _cConta			:= space(10) 

MontaListBox(_cProposta,_cContrato)

//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+
If Len( aVetor ) > 0

   	DEFINE MSDIALOG oDlg18 TITLE cTitulo FROM 000,000 TO 391,760 PIXEL

	@005,005 LISTBOX oLbx FIELDS HEADER	  "Parcela",;
	                                      "Tipo",;
	                                      "Vencto",;
	                                      "Parcela",;
	                                      "Acrescimo",;
	                                      "Penalidade",;
	                                      "Desconto",;
	                                      "Negociado";	                                      
	                                      SIZE 370,140 OF oDlg18 PIXEL  

	oLbx:SetArray( aVetor )
	oLbx:bLine := {|| {aVetor[oLbx:nAt,1],;
	                    aVetor[oLbx:nAt,2],;
	                    aVetor[oLbx:nAt,3],;
 			Transform(	aVetor[oLbx:nAt,4],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt,8],"@e 9,999,999.99"),;	                     			
  			Transform(	aVetor[oLbx:nAt,5],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt,6],"@e 9,999,999.99"),;	                    
  			Transform(	aVetor[oLbx:nAt,7],"@e 9,999,999.99")}}	                    																                                      

	@152,327 BUTTON "&Sair"  		SIZE 50,12 ACTION (RestArea( aSalvAmb ),oDlg18:End())
	@166,327 BUTTON "&Estornar" 	SIZE 50,12 ACTION (Estorno(_cProposta,_cContrato),RestArea( aSalvAmb ),oDlg18:End())
	@180,327 BUTTON "&Efetivar" 	SIZE 50,12 ACTION (Efetiva(_nOpcao,_cProposta,_cContrato),RestArea( aSalvAmb ),oDlg18:End())

	// BANCO/AGENCIA/CONTA

    x:=-05
    y:=056                                                                  

  	@x+155,y+184 to @x+197,y+266 TITLE " ONDE RECEBER? "
	
	@x+165,y+194 SAY "Banco:"
	@x+175,y+190 SAY "Agencia:"
	@x+185,y+196 SAY "Conta:"
	@x+163,y+217 GET _cBanco   PICTURE "@!"  SIZE 015,010 F3 "SA6"
	@x+173,y+217 GET _cAgencia	PICTURE "@!"  SIZE 020,010 
	@x+183,y+217 GET _cConta 	PICTURE "@!"  SIZE 035,010 

	MostraTotais()

    ACTIVATE MSDIALOG oDlg18 CENTER
Else
   	Aviso( cTitulo, "Nao foi encontrado titulos negociados para este contrato!", {"Ok"} )
Endif

Return

//+-------------------------------------+
//| Carrega o vetor conforme a condicao |
//+-------------------------------------+
Static Function MontaListBox(_cProposta,_cContrato)

Local _nParcela		:= 0
Local _nDesconto  	:= 0
Local _nNegociado 	:= 0
Local _nPenalidade 	:= 0
Local _nAcrescimo  	:= 0
					 
_ntParcela 		:= 0
_ntPenalidade	:= 0
_ntDesconto		:= 0
_ntNegociado	:= 0
						 
aVetor:={}

dbSelectArea("LF7")
LF7->(DbSetOrder(1))
LF7->(DbSeek(xFilial("LF7")+_cProposta))
While !LF7->(Eof()) .and.	xFilial("LF7")		== LF7->LF7_FILIAL		.and.;
							LF7->LF7_PROPOS		== 	_cProposta
	If	LF7->LF7_QUITAR	== 	"S"
	
		_bFlagZ7 := .T.
		_cPrefixo := LF7->LF7_PREFIX

		dbSelectArea("SE1")	
		SE1->(DbSetOrder(1))
		If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato+LF7->LF7_PARCEL))
			If SE1->E1_SALDO + SE1->E1_ACRESC +  LF7->LF7_QMULTA + LF7->LF7_QJUROS <> LF7->LF7_QSALDO
				_bFlagE1 := .F.
				_cParcAlteradas := alltrim(_cParcAlteradas) + _cPrefixo+"/"+_cContrato+"/"+LF7->LF7_PARCEL+"," 
			EndIf
		Else                                                                                     
			_bFlagE1 := .F.				
			_cParcAlteradas := alltrim(_cParcAlteradas) + _cPrefixo+"/"+_cContrato+"/"+LF7->LF7_PARCEL+","
		EndIf

		LFD->(DbSetOrder(1))
		LFD->(DbSeek(xFilial("LFD")+SE1->E1_CYTIPO))
    	
		_nPenalidade	:= LF7->LF7_QJUROS + LF7->LF7_QMULTA + LF7->LF7_QCMATS
		_nParcela 		:= LF7->LF7_QSALDO - LF7->LF7_QCM - _nPenalidade
		_nDesconto		:= LF7->LF7_QDESCT
		_nAcrescimo 	:= LF7->LF7_QCM
		_nNegociado		:= _nParcela + _nAcrescimo + _nPenalidade - _nDesconto

   		aAdd(aVetor,{	SE1->E1_PARCELA,;
						Alltrim(LFD->LFD_DESC),;
						SE1->E1_VENCTO,;
						_nParcela,;
						_nPenalidade,;
   	 	                _nDesconto,;
					    _nNegociado,;
					    _nAcrescimo})

		// Totais
		_ntParcela 		+= _nParcela
		_ntPenalidade	+= (_nPenalidade + _nAcrescimo)
		_ntDesconto		+= _nDesconto
		_ntNegociado	+= _nNegociado
       	                                 
	EndIf  	
	LF7->(DbSkip())
EndDo


//	Busca o Valor do Residuo que foi negociado
_ntResiduo  := 0
_ntResiduoP := 0
_ntResiduoJ := 0	
LF8->(DbSetOrder(1))
If LF8->(DbSeek(xFilial("LF8")+_cProposta))
	While !LF8->(Eof()) .and.	LF8->LF8_FILIAL == xFilial("LF8") 	.and.;
								LF8->LF8_PROPOS == _cProposta
		If	LF8->LF8_QUITAR	== "S"
			_ntResiduo  += LF8->LF8_RESTOT
			_ntResiduoP += LF8->LF8_RESTTP
			_ntResiduoJ += LF8->LF8_RESTTJ
		EndIf
		
		LF8->(DbSkip())
	End
	_ntNegociado += _ntResiduo
    EndIf

Return                               

// -----------------------------------------------------------------------------                                                                       
Static Function MostraTotais()
Local x:=0,y:=0

    x:=10 
    y:=005                                                                         
	
  	@x+155,y+00 to @x+182,y+230 TITLE " NEGOCIADO "
	
	@x+160,y+05  SAY "Parcelas:"
	@x+160,y+50  SAY "Acresc+Penalid"
	@x+160,y+095 SAY "Descontos:"
	@x+160,y+140 SAY "Residuo:"
	@x+160,y+185 SAY "Negociado:"	
	
	@x+167,y+005 GET _ntParcela	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+167,y+050 GET _ntPenalidade	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+167,y+095 GET _ntDesconto   PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+167,y+140 GET _ntResiduo   	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@x+167,y+185 GET _ntNegociado 	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
Return

// -----------------------------------------------------------------------------
// Efetiva a Negociacao
Static Function Efetiva(_nOpcao,_cProposta,_cContrato) 
                    
If !_bFlagZ7
	Aviso(cTitulo, "Nao existe nenhuma negociacao para este contrato.", {"Ok"} )
	Return	
EndIf

If !_bFlagE1
	Aviso(cTitulo, "Foi efetuado alteracao(oes) ou baixa(s) no Contas a Receber, em parcela(s) negociada(s) para quitacao. Verifique Pref/Num/Parc: (" + _cParcAlteradas + "). Favor Estornar a Quitação", {"Ok"} )
	Return	
EndIf
                                              
// Consiste o Banco Agencia e Conta
dbSelectArea("SA6")
SA6->(DbSetOrder(1))
if !SA6->(DbSeek(xFilial("SA6")+_cBanco+_cAgencia+_cConta))
	Aviso(cTitulo, "Verifique os dados informados no Banco, Agencia e Conta!", {"Ok"} )
	Return	
EndIf
	
If MsgYesNo("Confirma a Efetivacao da Quitacao Negociada?","Confirmação")	    
	Processa( {|| ProcEfetiva(_nOpcao,_cProposta,_cContrato) } , 'Processando a Efetivacao da Quitacao' )
EndIf

Return                      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcEfetivaºAutor ³Microsiga           º Data ³  03/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcEfetiva(_nOpcao,_cProposta,_cContrato)

Local aVetor 		:= {}
Local _nValReceb 	:= 0     
Local _cE1_TIPO		:= space(3)
Local _cE1_CYPART	:= space(3)
Local _nContador	:= 0
Local _nLF7RecNo	:= 0

_nContador := 0

dbSelectArea("LF7")
LF7->(DbSetOrder(2))
If LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cProposta))
	While !LF7->(Eof()) .and. LF7->LF7_FILIAL == xFilial("LF7") .and. LF7->LF7_PREFIX == _cPrefixo .and. LF7->LF7_PROPOS == _cProposta
				_nContador := _nContador + 1             	
				LF7->(DbSkip())
            End
		EndIf
		
		ProcRegua(_nContador + 6)

		//+----------------+
		//| GERA HISTORICO |
		//+----------------+
		IncProc("Gerando Historico...")
		T_GrvHist(_nOpcao,_cProposta,.T.)	
		IncProc("Processando Residuo...")
		
		lMsErroAuto := .F.		
		
		//+-------------------------------------+
		//| GERA E1 DO RESIDUO, CASO NECESSARIO |
		//+-------------------------------------+	    
   	 	If _ntResiduo > 0

			T_GeraResiduo(_cPrefixo, _cProposta, _cContrato, _ntResiduo, _ntResiduoP,_ntResiduoJ, dDataBase, (dDataBase + 10), "QUITACAO", .T., _cBanco, _cAgencia, _cConta, "00","00")
			
			If !lMsErroAuto
				//+-------------+
				//| ATUALIZA Z8 |
				//+-------------+
				LF8->(DbSetOrder(1))
 				If LF8->(DbSeek(xFilial("LF8")+_cProposta))
 					While !LF8->(Eof()) .and. LF8->LF8_FILIAL == xFilial("LF8") .and. LF8->LF8_PROPOS == _cProposta  
 						if LF8->LF8_QUITAR == "S"
			 				RecLock("LF8",.F.)
			   				LF8->LF8_QUITAR  := ""        
							LF8->LF8_RESTOT  := 0
							LF8->LF8_RESTTP  := 0
							LF8->LF8_RESTTJ  := 0							
   	    					LF8->(MsunLock())
						EndIf
						LF8->(DbSkip())
 					End
  				Endif
	 		Else
				Return
	  		EndIf
	  	EndIf

		IncProc("Verificando Titulos...")
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
		//³PROCESSA Z7³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LF7")
  	   	LF7->(DbSetOrder(2))
  		if LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cProposta))
			While !LF7->(Eof()) .and. LF7->LF7_FILIAL == xFilial("LF7") .and. LF7->LF7_PREFIX == _cPrefixo .and. LF7->LF7_PROPOS == _cProposta  
				
				IncProc("Baixando Titulos... Parcela (" + LF7->LF7_PARCEL +")")
				
				if	LF7->LF7_QUITAR	== "S"
					
					_nLF7RecNo	:= LF7->(recno())
					lMsErroAuto := .F.
					_nValReceb	:= LF7->LF7_QSALDO - LF7->LF7_QDESCT //+ LF7->LF7_QCM + LF7->LF7_QCMATS + LF7->LF7_QMULTA + LF7->LF7_QJUROS 
					SE1->(DbSetOrder(1))
					
					If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato+LF7->LF7_PARCEL))
                    	_cE1_TIPO	:= SE1->E1_TIPO
						_nValReceb	-= SE1->E1_SDDECRE    				
    				Else
        				_cE1_TIPO	:= "CH"
       				EndIf
					
					If LF7->LF7_QCM > 0
					
						dbSelectArea("SE1")	
						SE1->(DbSetOrder(1))
						If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato+LF7->LF7_PARCEL))
							if SE1->E1_CYCCRES = "S"
								RecLock("SE1",.F.)
								SE1->E1_CYROTQ	:=	"S"								
								SE1->E1_CYCMATR	:= LF7->LF7_QCMATS
								SE1->E1_ACRESC	:= LF7->LF7_QCM
								SE1->E1_SDACRES	:= SE1->E1_ACRESC
								SE1->(MsunLock())
							Else
								RecLock("SE1",.F.)
								SE1->E1_CYROTQ	:=	"S"								
								SE1->E1_CYCMATR	:= LF7->LF7_QCMATS
								SE1->(MsunLock())
							EndIf
						EndIf
					
					Else
						dbSelectArea("SE1")	
						SE1->(DbSetOrder(1))
						If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato+LF7->LF7_PARCEL))
							RecLock("SE1",.F.)
							SE1->E1_CYROTQ	:=	"S"
							SE1->E1_CYCMATR	:= LF7->LF7_QCMATS
							SE1->(MsunLock())
						EndIf
					EndIf
		
					// VERIFICA SE EXISTE O TIPO DE TITULO
					SX5->(DbSetOrder(1))	
					if !SX5->(DbSeek(xfilial("SX5")+"05"+_cE1_TIPO))		
						_cX5_DESCRI := "A DEFINIR"
				
						SX5->(DbSetOrder(1))	
						if SX5->(DbSeek(xfilial("SX5")+"24"+_cE1_TIPO))
					          _cX5_DESCRI := SX5->X5_DESCRI
						EndIf
				
					    Reclock("SX5",.T.)
					    SX5->X5_FILIAL := xfilial("SX5")
						SX5->X5_TABELA := "05"
						SX5->X5_CHAVE  := _cE1_TIPO
						SX5->X5_DESCRI := _cX5_DESCRI
						SX5->(MsUnlock())
					EndIf
							    
					aVetor := {		{"E1_PREFIXO"		,_cPrefixo         	,Nil},;
  		  							{"E1_NUM"		 	,_cContrato        	,Nil},;
									{"E1_PARCELA"	 	,LF7->LF7_PARCEL   ,Nil},;
									{"E1_TIPO"	    	,_cE1_TIPO         	,Nil},;
									{"AUTMOTBX"	    	,"NOR"             	,Nil},;
									{"AUTDTBAIXA"	 	,dDataBase         	,Nil},;
									{"AUTDTCREDITO" 	,dDataBase         	,Nil},;
									{"AUTHIST"	    	,'Baixa Aut.Rotina Quitacao',Nil},;
									{"AUTBANCO"			,_cBanco			,Nil},;
									{"AUTAGENCIA"		,_cAgencia			,Nil},;
									{"AUTCONTA"			,_cConta			,Nil},;
									{"AUTCONTA"			,_cConta			,Nil},;
									{"AUTACRESC"		,LF7->LF7_QCM		,Nil},;
  									{"AUTDESCONT"		,LF7->LF7_QDESCT	,Nil},;
  									{"AUTMULTA"			,LF7->LF7_QMULTA + LF7->LF7_QCMATS	,Nil},;
  									{"AUTJUROS"			,LF7->LF7_QJUROS	,Nil},;
  									{"AUTDECRESC"		,0					,Nil},;
  									{"AUTVALREC"	 	,_nValReceb        	,Nil}}
 	  				MSExecAuto({|x,y| fina070(x,y)},aVetor,3)
				
					LF7->(DBGOTO(_nLF7RecNo))
				
					If lMsErroAuto = .T.
						Alert("Erro ao Baixar parcela no Contas a Receber! (Pref/Num/Parc: " + _cPrefixo + "/" + _cContrato + "/" + LF7->LF7_PARCEL + ")")
						MostraErro()
					Else
					    RecLock("LF7",.F.)          
					    LF7->LF7_STATUS  := "F"
				  	  	LF7->LF7_QUITAR  := ""        
				  	  	LF7->LF7_QSALDO  := 0
			   		 	LF7->LF7_QJUROS  := 0
			  		  	LF7->LF7_QMULTA  := 0
			   		 	LF7->LF7_QCMATS  := 0
			   	 		LF7->LF7_QDESCT := 0
					    LF7->LF7_QCM     := 0
			    		LF7->LF7_QDATA   := CTOD("")
						LF7->(MsunLock())
					Endif
				EndIf
				
				LF7->(DbSkip())
			End
		EndIf

		
		//+-----------------------------------------+
		//| ATUALIZA NO Z5 DATA RENEG. E QTD RENEG. |
		//+-----------------------------------------+		
		IncProc("Atualizando Z5...")
		
		DbSelectArea("LEB")
		DbSetOrder(1)
		If DbSeek(xFilial("LEB") + _cProposta )
		    RecLock("LEB",.F.)
		    LEB->LEB_DTRENE := dDataBase
   			LEB->LEB_QTDREN := LEB->LEB_QTDREN + 1
   			LEB->(MsunLock())
	  	Endif
	

		//+-------------------------------------+
		//| ATUALIZA NO Z5 O STATUS DO CONTRATO |
		//+-------------------------------------+        
	 
		IncProc("Verificando Fechamento...")
	
		if T_FlagFecha(_cProposta,_cContrato,.F.)
			T_StatusProposta(_cProposta,"5")
		EndIf
		
		IncProc("Fim...")
Return

// -----------------------------------------------------------------------------
// Estornar a Negociacao
Static Function Estorno(_cProposta,_cContrato) 
                  
	if !_bFlagZ7
   		Aviso(cTitulo, "Nao existe nenhuma negociacao para ser estornada.", {"Ok"} )
		Return	
	EndIf
		
	If MsgYesNo("Confirma o Estorno na Negociacao de Quitacao?","Confirmação")	    

		//+-------------+
		//| ATUALIZA Z7 |
		//+-------------+
		if _ntResiduo > 0
			LF8->(DbSetOrder(1))
  			If LF8->(DbSeek(xFilial("LF8")+_cProposta))
  				While !LF8->(Eof()) .and. LF8->LF8_FILIAL == xFilial("LF8") .and. LF8->LF8_PROPOS == _cProposta  
  					if LF8->LF8_QUITAR == "S"
				   	 	RecLock("LF8",.F.)
				    	LF8->LF8_QUITAR  := ""        
	   	    			LF8->(MsunLock())
  					EndIf
					LF8->(DbSkip())
 				End
  			Endif
   		EndIf
        

		//+-------------+
		//| PROCESSA Z7 |
		//+-------------+
		dbSelectArea("LF7")
  	   	LF7->(DbSetOrder(2))
  		if LF7->(DbSeek(xFilial("LF7")+_cPrefixo+_cProposta))
			While !LF7->(Eof()) .and. LF7->LF7_FILIAL == xFilial("LF7") .and. LF7->LF7_PREFIX == _cPrefixo .and. LF7->LF7_PROPOS == _cProposta  
				if	LF7->LF7_QUITAR	== "S"
					// Atualiza Z7
				    RecLock("LF7",.F.)
			  	  	LF7->LF7_QUITAR  := ""        
			  	  	LF7->LF7_QSALDO  := 0
		   		 	LF7->LF7_QJUROS  := 0
		  		  	LF7->LF7_QMULTA  := 0
		   		 	LF7->LF7_QCMATS  := 0
		   	 		LF7->LF7_QDESCT  := 0
				    LF7->LF7_QCM     := 0				    		   	 		
		    		LF7->LF7_QDATA   := CTOD("")
					LF7->(MsunLock())
				EndIf
			
				LF7->(DbSkip())
			End
		EndIf
        Alert("Estorno OK!")
	EndIf
Return
