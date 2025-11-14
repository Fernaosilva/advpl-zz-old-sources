#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Rcomw11  ºAutor  ³ Valdir Faria       º Data ³  Dez/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³        Envio dos Pedidos de Compras p/ confirmação         º±±
±±do prazo de entrega. - PDconfirma.htm                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown - MR - Inntecnet                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³Chamado³ ALTERACAO OCORRIDA                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³18/07/08³ Correcao da mensagem do pedido               ³±±
±±³Luiz Cesar     ³22/07/08³ Correcao email fornecedor                    ³±±
±±³Luiz Cesar     ³28/07/08³ Mudanca do titulo do e-mail                  ³±±
±±³Luiz Cesar     ³28/10/08³ Nao considerar AE                            ³±±
±±³Luiz Cesar     ³19/05/09³ Disponibiliza parametros na tela             ³±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±³Fernando Avelar³22/01/13³ Exclui fornecedor estrangeiro do WF CH 255489³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³18/06/13³268515³ Ajustes no fonte pois a rotina nao es-³±±
±±³ (MRC)         ³        ³      ³tava funcionando conforme o esperado   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³01/10/14³305747³ INCLUI PARAMETRO PARA FILTRAR         ³±±
±±³               ³        ³      ³ FORNECEDOR                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³19/10/15³333200³ INCLUI CONDICAO DE PAGAMENTO          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Rcomw11(aParams, oProcess)

//Felipe - 18/06/13 - Criacao de variaveis privadas
Private _aEmpFil := {}
Private _nStart  := 0

If ValType(aParams) == 'A'
	_lViaMenu := .f.
	WfPrepEnv(aParams[1], aParams[2])
	cFilAnt := aParams[2]
	CHKFILE("SC7")
	CHKFILE("SX6")	
	OkProc(aParams)
Else
	_lViaMenu := .t.
	aParams  := { cEmpAnt, cFilAnt }
	_aEmpFil := { cEmpAnt, cFilAnt }
	Processa( { || OkProc(aParams) }, 'Processando Pedidos...' )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OkProc   ºAutor  ³ Valdir Faria       º Data ³  Dez/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento do programa.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rcomw11.prw                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OkProc(aParams)

//Luiz Cesar - 28/10/2008 - Nao considerar AE
Local _cTpAe := alltrim(GETMV("CE_TPAE"))

Local _lparped := .f.
Local _cNumero   := ""
Local _cMailFor  := ""
Local _lProcesso := .f.
Local _aTipoPro  := &(GETMV("CE_TPPRO3"))

Private _cRWFForne :=GETMV("CE_CERECWF")

 _nDias := GETMV("CE_DIASPD")
If Select("TRC7") > 0
	DbSelectArea("TRC7")
	DbcloseArea("TRC7")
EndIf 

// Luiz Cesar - 19/05/2009 - Disponibiliza parametros na tela
If	_lViaMenu .and. Aviso("Atencao","Deseja informar parametros?",{"Sim","Nao"}) = 1
    _lparped := .t.
    
    cPerg      := "RCOMW11PG1"

    PutSX1(cperg,"01","Pedido de         ?","","","mv_ch1","C",09,0,0,"G","",""	,"",,"mv_par01","","","","","","","","","","","","","","","","",{""})
    PutSX1(cperg,"02","Pedido ate        ?","","","mv_ch2","C",09,0,0,"G","",""	,"",,"mv_par02","","","","","","","","","","","","","","","","",{""})
    PutSX1(cperg,"03","Data de           ?","","","mv_ch3","D",08,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{""})
    PutSX1(cperg,"04","Data Ate          ?","","","mv_ch4","D",08,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{""})
    // RICARDO LIMA - 01/10/14
    PutSX1(cperg,"05","Fornecedor de     ?","","","mv_ch5","C",06,0,0,"G","","","",,"mv_par05","","","","","","","","","","","","","","","","",{""})
    PutSX1(cperg,"06","Fornecedor Ate    ?","","","mv_ch6","C",06,0,0,"G","","","",,"mv_par06","","","","","","","","","","","","","","","","",{""})

    if !pergunte(cPerg,.T.)    
       Return
    endif
	
endif

//Fernando Avelar  - 22/01/2013 - inclusao da validacao do fornecedor estrangeiro (A2_EST)

_cQ10 := " SELECT '  ' AS TROK,' ' AS VAI, SC7.R_E_C_N_O_ AS NREC, SC7.C7_EMISSAO, SC7.C7_NUM, SC7.C7_ITEM, "+Chr(13)+Chr(10)
_cQ10 += " SC7.C7_PRODUTO, SC7.C7_QUANT, SC7.C7_UM, SC7.C7_DATPRF,SC7.C7_PRECO, SC7.C7_TOTAL, SC7.C7_DESC1, SC7.C7_CEULTHO,SC7.C7_CONAPRO,  "+Chr(13)+Chr(10)
_cQ10 += " SA2.A2_NREDUZ, SA2.A2_NOME, SA2.A2_COD, SA2.A2_LOJA, SA2.A2_END, SA2.A2_CONTATO, "+Chr(13)+Chr(10)	
_cQ10 += " SA2.A2_NR_END, SA2.A2_BAIRRO, SA2.A2_MUN,  SA2.A2_FAX,"+Chr(13)+Chr(10)	
_cQ10 += " SA2.A2_EMAIL,SA2.A2_TEL, SC7.C7_CEDATA1, SC7.C7_CEDATA2,SC7.C7_USER, SC7.C7_FILIAL, SC7.C7_COND "+Chr(13)+Chr(10)	
_cQ10 += " FROM  "+RetSqlName("SC7")+" SC7, "+RetSqlName("SA2")+" SA2 "+Chr(13)+Chr(10)
_cQ10 += " WHERE SC7.C7_FILIAL      =  '"+xFilial("SC7")+"'  "+Chr(13)+Chr(10)
_nPrimeir:=1
_quantos:=Len(_aTipoPro)
For _ii:= 1 to _quantos
	_cQ10 += IF(_nPrimeir=1," and("," or ")+" Substr(SC7.C7_PRODUTO,1,"+STRZERO(Len(ALLTRIM(_aTipoPro[_II])),2,0)+")= '"+ALLTRIM(_aTipoPro[_II])+"' "+Chr(13)+Chr(10)
	_nPrimeir:=_nPrimeir+1
Next
	
_cQ10 += ") AND   SC7.C7_QUJE        <  SC7.C7_QUANT    "+Chr(13)+Chr(10)
_cQ10 += " AND   SC7.C7_RESIDUO    <>  'S'             "+Chr(13)+Chr(10)
//Felipe - 18/06/13 - Apresenta apenas pedidos aprovados
_cQ10 += " AND   SC7.C7_CONAPRO    =  'L'             "+Chr(13)+Chr(10)
if _lparped
   _cQ10 += " AND   SC7.C7_NUM BETWEEN  '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
   _cQ10 += " AND   SC7.C7_EMISSAO BETWEEN  '"+dtos(MV_PAR03)+"' AND '"+dtos(MV_PAR04)+"' "+Chr(13)+Chr(10)
   // RICARDO LIMA - 01/10/14
   _cQ10 += " AND   SC7.C7_FORNECE BETWEEN  '"+ MV_PAR05 +"' AND '"+ MV_PAR06 +"' "+Chr(13)+Chr(10)
endif   
_cQ10 += " AND   SC7.C7_CECONFD    <>  'S'             "+Chr(13)+Chr(10)
_cQ10 += " AND   SC7.C7_CE_FERW     =  ' ' "+Chr(13)+Chr(10)
_cQ10 += " AND   SubStr(SC7.C7_CEULTHO,1,8) <> '"+Dtos(dDataBase)+"' "+Chr(13)+Chr(10)
_cQ10 += " AND   SC7.D_E_L_E_T_     <>  '*'             "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.A2_FILIAL      =  '"+xFilial("SA2")+"'  "+Chr(13)+Chr(10)    
_cQ10 += " AND   SA2.A2_EST <> 'EX' "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.A2_COD         =  SC7.C7_FORNECE  "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.A2_LOJA        =  SC7.C7_LOJA     "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.A2_EMAIL      <> '"+Space(TamSX3( "A2_EMAIL" )[1])+"' "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.D_E_L_E_T_     <>  '*'             "+Chr(13)+Chr(10)
_cQ10 += " AND   Substr(SC7.C7_CEULTHO,1,8) <  '"+DtoS(dDataBase)+"' "+Chr(13)+Chr(10) 

// Luiz Cesar - 28/10/2008 - Nao considerar AE
_cQ10 += " AND   SC7.C7_TIPO <> '"+_ctpAE+"' "+Chr(13)+Chr(10) 
_cQ10 += " ORDER BY C7_FILIAL, C7_NUM, C7_ITEM "+Chr(13)+Chr(10) 
	
memowrite("CONFWF.SQL",_cQ10)	

dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQ10),"TRC7",.F.,.T.)
DbGoTop()

If _lparPed .and. TRC7->(eof())
   alert("Nao ha pedido(s) encontrado(s)")
   Return
endif

If _lViaMenu //.and. !_lparPed
   If !MarcaBRW()
      If Select("TRC7") > 0
         DbSelectArea("TRC7")
         DbcloseArea("TRC7")
      EndIf
      Return
   EndIf
Endif

If Select("TRC7") > 0
	DbSelectArea("TRC7")
	DbcloseArea("TRC7")
EndIf

If !_lProcesso
	ConOut('Nao Houve Processamento')
Else
	ConOut('E-Mails Enviados: '+Str(_nStart))
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarcaBrw ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marcar os Pedidos      as serem enviadas.                   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw11.prw                                                ³±±
±±³Adaptado por Valdir Faria - Inntecnet                        Dez/2007  ³±±
±±³Uso       ³ Confirme_w11 para Rcomw11.prw                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MarcaBrw()

Local _cSelect := "", _cArqDBF := CriaTrab(Nil,.f.)
Private _lVai := .f.

DbSelectArea('TRC7')
DbGoTop()
If Eof()
	Aviso('Sem Dados','Nao ha Dados a Serem Enviados.',{'Ok'})
	Return(.f.)
EndIf

Copy To &_cArqDBF

Vai(_cArqDbf)

Return(_lVai)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Vai      ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe as informacoes para a selecao.                        ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±³Adaptado por Valdir Faria - Inntecnet                        Nov/2007  ³±±
±±³Uso       ³ Confirme_W11 para Rcomw11.prw                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Vai( pcDbf )

aRotina   := { { "Mark/Desmk"   ,'U_MarkDw11()' , 0 , 4} }
Aadd( aRotina, { "Reenvio", 'U_Confw11()' , 0 , 4} )

_aCampos  := {}
AADD(_aCampos,{"TROK"      ,"","  ",""})
AADD(_aCampos,{"C7_NUM"    ,"","Pedido",""})
AADD(_aCampos,{"C7_ITEM"   ,"","Item",""})
AADD(_aCampos,{"C7_PRODUTO","","Produto",""})
AADD(_aCampos,{"C7_DESC1"  ,"","Descricao",""})
AADD(_aCampos,{"C7_DATPRF" ,"","Data Necessid",""})
AADD(_aCampos,{"C7_QUANT"  ,"","Quantidade","@E 999999999.99"})

U_UsarDbf( pcDbf+GetDbExtension(), "TRC7" ) // Funcao esta no fonte Rcomw02
DbSelectArea("TRC7")
DbGoTop()

While !Eof()
                                            
    _dDatprf := substr(TRC7->C7_DATPRF,7,2)+"/"+substr(TRC7->C7_DATPRF,5,2)+"/"+substr(TRC7->C7_DATPRF,3,2)
    _dDatprf := ctod(_dDatprf)

   	//If (!Empty(TRC7->C7_CEULTHO) .and. _nDias>=(TRC7->C7_DATPRF-dDataBase))
   	If (!Empty(TRC7->C7_CEULTHO) .and. _nDias>=(_dDatprf-dDataBase))

   	   If Reclock("TRC7",.F.)
   	      delete
   	     MsUnlock()
   	   Endif
   	Endif  
   	DbSkip()
End


_xArqInd := Left(pcDbf, 7) + 'A'

IndRegua("TRC7",_xArqInd,"C7_NUM+C7_ITEM",,,"Indexando...")

lInvert   := .f.
cCadastro := "Selecao dos Pedidos de Compras p/ validar o prazo de entrega"
_cMarca   := GetMark()
MarkBrow("TRC7","TROK",,_aCampos,.F.,_cMarca)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Confirme  ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Enviar os dados Selecionados.                               ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw05.prw                                                ³±±
±±³Adaptado por Valdir Faria - Inntecnet                        Nov/2007  ³±±
±±³Uso       ³ Confirme_w11 para Rcomw11.prw                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Confw11(pcId)

dbSelectArea("TRC7")
TRC7->(dbGoTop())
ProcRegua(RecCount())

While !Eof()
	
	IncProc()

	//Felipe - 18/06/13 - Deixa no alias temporario apenas os registros marcados para envio
	If Empty(TRC7->TROK)
		TRC7->(RecLock("TRC7",.f.))
		TRC7->(dbDelete())
		TRC7->(MsUnLock())
	Else
		_lVai := .t.
	EndIf	
	
	TRC7->(dbSkip())
	
EndDo

If !_lVai
	Aviso("Não Houve Processamento","É obrigatório selecionar ao menos um item. Acesse novamente esta rotina.",{'Ok'})
Else
	RCW11_ENV() //Felipe - 18/06/13 - Funcao que envia o email
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarkDw11 ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Masca/Demasque os registros			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw11.prw                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MarkDw11()

aOp  := {"Todos","Atual","Cancelar"}
cTit := "Marcacao x Remarcacao"
cMsg := 'Escolha uma das Opcoes abaixo:'
nOp  := Aviso(cTit,cMsg,aOp)

DbSelectArea('TRC7')
Procregua(1)
IncProc('Estabelecendo Selecao...')
If nOp == 1      // Marcar/Desmarcar todos
	DbGoTop()
	While !Eof()
		RecLock('TRC7',.f.)
		If !Empty(TRC7->TROK)  // Esta Marcado. Desmarcar.
			Field->TROK := '  '
		Else                  // Nao esta Marcado. Marcar.
			Field->TROK := _cMarca
		EndIf
		MsUnLock()
		DbSkip() 
	EndDo
ElseIf nOp == 2  // Marcar/Desmarcar somente o Atual
	RecLock('TRC7',.f.)
	If !Empty(TRC7->TROK)  // Esta Marcado. Desmarcar.
		Field->TROK := '  '
	Else                  // Nao esta Marcado. Marcar.
		Field->TROK := _cMarca
	EndIf
	MsUnLock()
Else             // Cancelar
	Return
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RCW11_ENV ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia o email aos fornecedores		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Rcomw11.prw                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RCW11_ENV()

dbSelectArea("TRC7")
TRC7->(dbGoTop())

While TRC7->(!Eof())

	//Felipe - 18/06/13 - Retirada da validcao de modo que o sistema envie qualquer um dos pedidos que aparecam no browse 
	//If ( !Empty(TRC7->C7_CEULTHO) .AND. (STOD(TRC7->C7_DATPRF)-dDataBase)>_nDias )
   	//	dbSelectArea("TRC7")
	//	TRC7->(dbSkip())
	//	Loop
	//Endif
	
	_cContato:=  Alltrim(TRC7->A2_CONTATO)
	_cNumero  := TRC7->C7_NUM
	_cA2Nome:=TRC7->A2_NOME
	_cA2Cod:=TRC7->A2_COD
	_cLoja:=TRC7->A2_LOJA
	_cEnd:=TRC7->A2_END
	_cnEnd:=TRC7->A2_NR_END
	_cBairro:=TRC7->A2_BAIRRO

	//Luiz Cesar - 22/07/2008 - Ajuste para mostrar e-mail enviado
	_cMun     := TRC7->A2_MUN + " - " + Alltrim(TRC7->A2_EMAIL)
	_cTel1    := TRC7->A2_TEL
	_cFax     := TRC7->A2_FAX
	_cTel2    := Alltrim(TRC7->A2_TEL)
	_cNum     := TRC7->C7_NUM
	_cfilial  := TRC7->C7_FILIAL 
	_cNumConf := IF(Empty(TRC7->C7_CEDATA1).and.Empty(TRC7->C7_CEDATA2),"1a.",IF(!Empty(TRC7->C7_CEDATA1).and.Empty(TRC7->C7_CEDATA2),"2a.","3a." ))
	_cCondPag := TRC7->C7_COND  // Ricardo Lima - 20/10/15
	_cDescrCP := ALLTRIM(Posicione("SE4",1,xFilial("SE4") + _cCondPag ,"E4_DESCRI"))  // Ricardo Lima - 20/10/15
	//_lEnv   := .f.
	_lProcesso:= .t.
	_lSC      := .f.
	_xUser    := TRC7->C7_USER

	//Luiz Cesar - 22/07/2008 - Ajuste email do fornecedor - Alltrim
	_cMailFor := Alltrim(TRC7->A2_EMAIL)
	_cEmCompr :=""
	_cSC7num:=" "
	_ncIntes:=0
	_lBloqueio:=.f.

	dbSelectArea("TRC7")
	While TRC7->C7_NUM == _cNumero .AND. TRC7->(!EOF())
		If TRC7->C7_CONAPRO<>"L"
	 		_lBloqueio:=.t.
	 	Else
			TRC7->(RecLock("TRC7",.f.))
			TRC7->(dbDelete())
			TRC7->(MsUnLock())
		Endif
		TRC7->(dbSkip())
    End
    
	dbSelectArea("SC7")
	dbSetOrder(1)
	If dbSeek( xFilial("SC7") + _cNumero )
	
		While !Eof() .And. SC7->C7_NUM == _cNumero .and. !_lBloqueio
		
			If !_lSC
				_lSC := .t.
				oProcess:= TWFProcess():New( "000006", "Confirmação do Prazo" )
				oProcess:NewVersion(.T.)
				oProcess:NewTask( "CONFIRMAÇÃO DO PRAZO DE ENTREGA", "\WORKFLOW\HTML\PDCONFIRMA.HTM" )
	
				oHtml   := oProcess:oHTML
			    _cWFID := oProcess:fProcessId
				oProcess:bReturn  	:= "U_Rcomw12({'"+_aEmpFil[1]+"','"+_aEmpFil[2]+"'})"	    
	//		    ALERT(type(_cWFID))
				/*** Preenche os dados do cabecalho ***/
				oHtml:ValByName( "CROWN" , SM0->M0_NOMECOM  )			
				oHtml:ValByName( "A2_NOME"    , _cA2Nome)
				oHtml:ValByName( "A2_COD"     , _cA2Cod)
				oHtml:ValByName( "A2_LOJA"    , _cLoja)
				oHtml:ValByName( "A2_END"     , _cEnd)
				oHtml:ValByName( "A2_NR_END"  , _cnEnd)
				oHtml:ValByName( "A2_BAIRRO"  , _cBairro)
				oHtml:ValByName( "A2_MUN"     , _cMun)
				oHtml:ValByName( "A2_TEL"     , _cTel1)
				oHtml:ValByName( "A2_FAX"     , _cFax)
				oHtml:ValByName( "dDatabase" , dDataBase  )
				oHtml:ValByName( "xdDatabase" , dDataBase  )
				oHtml:ValByName( "TELCOMP",_cTel2)
				
				dbSelectArea("SY1")
			    dbSetOrder(3)
			    If MsSeek(xFilial("SY1")+_xUser)
		   		   oHtml:ValByName( "EMLCOMP",Alltrim(UsrRetMail(SY1->Y1_USER)))
		   		   _cEmCompr  :=  Alltrim(UsrRetMail(SY1->Y1_USER))
		   		   oHtml:ValByName( "COMPRADOR",Alltrim(SY1->Y1_NOME))
		   		Else
		   		   oHtml:ValByName( "EMLCOMP","")
		   		   oHtml:ValByName( "COMPRADOR","")
	            Endif
	
				oHtml:ValByName( "C7_NUM"     , _cNum )
				oHtml:ValByName( "C7_FILIAL"     , _cfilial )            
				oHtml:ValByName( "NUMCONF" ,_cNumConf)
				oHtml:ValByName( "CONDPAG" ,_cCondPag)  // Ricardo Lima - 20/10/15
				oHtml:ValByName( "DESPAG"  ,_cDescrCP)  // Ricardo Lima - 20/10/15
		        oHtml:ValByName( "WFID"    , _cWFID  )				
		        
			EndIf


			_cAgora:=U_fAgoraWF()
	       	_ncIntes:=	_ncIntes+1
	   	    AAdd( (oHtml:ValByName( "it.1"     )),   SC7->C7_ITEM )
	   	    AAdd( (oHtml:ValByName( "it.2"     )),   SC7->C7_PRODUTO ) 
	   	    AAdd( (oHtml:ValByName( "it.3"     )),   SC7->C7_DESCRI )
	   	    AAdd( (oHtml:ValByName( "it.4"     )),   SC7->C7_UM )
	   	    AAdd( (oHtml:ValByName( "it.5"     )),   TRANSFORM(SC7->C7_QUANT,"@E 999999999.99") )
	   	    AAdd( (oHtml:ValByName( "it.6"     )),   TRANSFORM(SC7->C7_PRECO,"@E 999,999,999.99") )
	   	    AAdd( (oHtml:ValByName( "it.7"     )),   TRANSFORM(SC7->C7_TOTAL,"@E 999,999,999.99") )
	   	    AAdd( (oHtml:ValByName( "it.8"     )),   SubStr(DTOS(SC7->C7_DATPRF),7,2)+"/"+SubStr(DTOS(SC7->C7_DATPRF),5,2)+"/"+SubStr(DTOS(SC7->C7_DATPRF),3,2))
	        AAdd( (oHtml:ValByName( "it.chk1"  )),  "Confirma")
	   	    AAdd( (oHtml:ValByName( "it.t19"     )),   "        " )
	   	    If SC7->C7_CECONFD<>'S' .AND. !(   (SC7->C7_DATPRF-dDataBase)>_nDias)
				AAdd( (oHtml:ValByName( "it.vai"     )),   "S" )
				AAdd( (oHtml:ValByName( "it.9"     )),   "Confirmando" )
			Else
				AAdd( (oHtml:ValByName( "it.vai"     )),   "N" )    	
				AAdd( (oHtml:ValByName( "it.9"     )),   If(SC7->C7_CECONFD<>'S',"Bloqueado",If(SC7->C7_RESIDUO="S","Eliminado",if(SC7->C7_QUANT>=SC7->C7_QUJE,"Atendido","Confirmado"))))
			Endif 
			If Reclock("SC7",.f.)
				SC7->C7_CEULTHO = _cAgora
	          	SC7->C7_CULTH2 = _cAgora              
	          	SC7->C7_WFID = _cWFID
	  	      	Dbunlock()
			Endif
	   	
			dbSelectArea('SC7')
			dbSkip()
			
		EndDo
   	
	Endif    

	If _lSC   
	
	    oHtml:ValByName( "xitens" , If(_ncIntes>1,"2","1")  )				
		_nStart ++
		ConOut('PD :: ENVIANDO PD '+_cNumero+' PARA '+_cMailFor)
		oProcess:cTo      := _cMailFor+IF(_cRWFForne="S",If(!empty(_cEmCompr),(";"+_cEmCompr),""),"")

		//Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta
		oProcess:cBCC := GetMv("CE_WFCBCC")		   

		//Luiz Cesar - 28/07/08 - Mudanca do titulo do e-mail
		oProcess:cSubject := "Confirmação prazo de entrega!"
		oProcess:cCC:=nil
		oProcess:cBCC:=nil

		If GetNewPar('MV_X_LNKEM','L') == 'L'
		    _cProcesso := "Queira por gentileza clicar no link ao lado para proceder com a confirmação"

			//Luiz Cesar - 18/07/08 - Ajuste da identificacao do processo - substituir cotacao
		    _cProcesso  += " do Prazo de Entrega do Pedido."

			cOldTo  := oProcess:cTo
			cOldCC  := oProcess:cCC
			cOldBCC := oProcess:cBCC
		
			//Uso um endereco invalido, apenas para criar o processo de workflow, mas sem envia-lo
			oProcess:cTo  := NIL
			oProcess:cCC  := NIL
			oProcess:cBCC := NIL
		
			//cMailId    := oProcess:Start()  // Crio o processo e gravo o ID do processo de Workflow
			//chtmlfile  := cmailid + ".htm"
			//cmailto    := "mailto:" + AllTrim( GetMV('MV_WFMAIL') )
			//chtmltexto := wfloadfile("\workflow\emp"+cEmpAnt+"\temp\" + chtmlfile )
			//chtmltexto := strtran( chtmltexto, cmailto, "WFHTTPRET.APL" )
			//wfsavefile("\workflow\Crown\" + chtmlfile+'l ', chtmltexto)
		
			oProcess:cSubject:="Confirmação do Prazo de Entrega"
			oProcess:cTo:=""
			cMailId := oProcess:Start("\WORKFLOW\CROWN")
			chtmlfile := cMailId + ".htm"			
		
			//A fc abaixo faz a criacao e envio do link para resposta
			U_EnviaLink(chtmlfile , cOldTo , cOldCC , cOldBCC , oProcess:cSubject , cFilAnt , 'CO' , _cNumero , _cProcesso , _cContato )

		Else
			oProcess:Start()
		EndIf
        
	EndIf
    
	dbSelectArea("TRC7")
    
EndDo

Return
