#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPROGRAMA: ณALUFIS21	ณAUTOR: ณ Alberto               ณDATA: ณ 22/02/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRI€O:ณ Alteracao do arquivo txt do sped pis cofins(registro C170) ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSINTAXE:  ณ Chamada padro para programas em RDMake. 		          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUSADO EM: ณ Compras - EDI  	     			                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Felipe (MRC)  ณ02/03/12ณ Chamado 237969: Ajusta o arquivo do SPED     ณฑฑ
ฑฑณ               ณ        ณ Fiscal, inserindo a CHave da NFe             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Alberto       ณ16/10/12ณ Chamado 237400: Projeto sped pis cofins.     ณฑฑ
ฑฑณ               ณ        ณ Correcao na geracao do registro D100         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Alberto       ณ16/10/12ณ Preencher a chave da nf-e se o campo 9 no    |ฑฑ
ฑฑณ               ณ        ณ registro C100 nao estiver preenchido.        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Alberto       ณ16/10/12ณ Correcao do registro 0111                    |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Alberto       ณ17/10/12ณ Correcao do campo 13-IND_PGTO do registro    |ฑฑ
ฑฑณ               ณ        ณ C100.Apos 01/07/12 o campo deve ser preenchi-ณฑฑ
ฑฑณ               ณ        ณ do com o codigo 02(Outros)                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ALUFIS21()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local _cPerg 	:= "ALUFIS21"
Private oLeTxt

VALPERG(_cPerg)
If !Pergunte(_cPerg)
	Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 200,1 TO 390,390 DIALOG oLeTxt TITLE OemToAnsi("Arquivo TXT SPED PIS COFINS")
@ 02,10 TO 080,190
@ 10,018 Say " Este programa ira ler o arquivo txt do sped pis cofins gerado    "
@ 18,018 Say " pelo Protheus e ira efetuar a correcao dos registros C170"
@ 26,018 Say "                                      "

@ 80,098 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 80,128 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)
@ 80,158 BMPBUTTON TYPE 05 ACTION Pergunte(_cPerg,.T.)

Activate Dialog oLeTxt Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OKLETXT  บ Autor ณ Alessandro Freire  บ Data ณ  20/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao chamada pelo botao OK na tela inicial de processamenบฑฑ
ฑฑบ          ณ to. Executa a leitura do arquivo texto.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function OkLeTxt()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Abertura do arquivo texto                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//16/10/12-Alberto- Ajuste na geracao do registro 0111
Private _dDataIni  :=' '
Private _dDataFim  :=' '
Private _nHandle 	:= 0

If File(mv_par01 )
	Ft_fuse( mv_par01 ) // Abre o arquivo
Else
	MsgAlert("O arquivo de nome "+mv_par01+" nao p๔de ser aberto! Verifique os parโmetros.","Aten็ใo!")
	Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa a regua de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunCont() },"Processando...")
Return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ RUNCONT  บ Autor ณ Alessandro Freire  บ Data ณ  20/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunCont()

Local _nTamFile, _cBuffer,_cBufTemp, _nBtLidos
Local aErros := {}
Local _cReg0 := ""
Local _nPosCgc := Iif(MV_PAR03=1,9,7)

_cEOL    := "CHR(13)+CHR(10)"
Private _cOutfile := FCREATE(alltrim(mv_par02), 1) //Arquivo de saida

ProcRegua( FT_FLastRec() )
FT_FGoTop()

Do While !FT_FEof()	

    _cLinha := ft_freadln() // Efetua a leitura da linha

    If substr(_cLinha,2,4)='0000'
		_aCampos:=LeCampos(_cLinha)

        If alltrim(_aCampos[_nPosCgc,3]) <> alltrim(SM0->M0_CGC)
           Alert("Arquivo referente a empresa incorreta")
           Exit
        Endif
	 	
    Endif

	If MV_PAR03 = 1 //Se eh Sped Pis Cofins

		If substr(_cLinha,2,4)='C170'
			_aCampos:=LeCampos(_cLinha)
	        
	        If !empty(_aCampos[29,3]) //Identifica se o produto utiliza PIS/COFINS de pauta (campo 29-ALIQ_PIS_QUANT)
	           //Retorna o valor do PIS/COFINS de pauta
	           _cCodigo:=substr(_aCampos[3,3],1,15)
	           _cFilial:=substr(_aCampos[3,3],16,02)
			   _cQuery  := "SELECT B1_COD,B1_VLR_PIS,B1_VLR_COF FROM " + RetSqlName("SB1") 
		       _cQuery  += " WHERE B1_FILIAL = '" + _cFilial + "'"
	    	   _cQuery  += " AND   B1_COD = '" + _cCodigo + "'"
		       _cQuery  += " AND   D_E_L_E_T_ = ' '"
	    	   _cQuery  := ChangeQuery(_cQuery)
		       DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSB1", .F., .F. )
	    	   DbSelectArea("TRBSB1")
	           _nValPIS := B1_VLR_PIS
	           _nValCOF := B1_VLR_COF
	           DbCloseArea()
	           
	           //Recalcula Quantidade base calculo PIS/COFINS
	           _nAliq_PIS := VAL(strtran(_aCampos[29,3],',','.'))
	           _nQtde     := VAL(strtran(_aCampos[5,3],',','.'))
	           _nQtdeBase := round((_nValPIS / _nAliq_PIS) * _nQtde,3)
               If val(STRTRAN(_aCampos[28,3],',','.')) <> _nQtdeBase 
		           _aCampos[28,3]:= alltrim(strtran(str(_nQtdeBase),'.',','))
               Endif
               If val(STRTRAN(_aCampos[34,3],',','.')) <> _nQtdeBase 
		           _aCampos[34,3]:= alltrim(strtran(str(_nQtdeBase),'.',','))
		       Endif
            Endif 
               //Se o valor da base calculo pis e cofins estiverem zerados deixar o campo em branco

            If _aCampos[5,3]='' .and._aCampos[26,3] ='0'
                  _aCampos[26,3] :=''
            Endif
            If _aCampos[5,3]='' .and._aCampos[32,3] ='0'
                  _aCampos[32,3] :=''
	        Endif
	        _cLinha :=GeraLinha(_aCampos) 
		ElseIf substr(_cLinha,2,4)='D100'  //16/10/12- Alberto-Correcao na geracao do registro D100
			_aCampos:=LeCampos(_cLinha)
	        
	        If _aCampos[5,3]='57' //Identifica se o modelo eh 57 (Especie CTE)
	           //Verifica qual eh o conteudo correto para o campo 13-TP_CT-e 
	           //0- CT-e Normal
	           //1- CT-e de complemento de precos
	           //2- CT-e de anulacao de valores
	           //3- CT-e substituto
	           _cFilial :=substr(_aCampos[4,3],4,02)
	           _cDoc    :=substr(_aCampos[9,3],1,9)
	           _cSerie  :=substr(_aCampos[7,3],1,3)
	           _cFornece:=substr(_aCampos[4,3],6,6)
	           _cLoja   :=substr(_aCampos[4,3],12,2)
			   _cQuery  := "SELECT * FROM " + RetSqlName("SF1") 
		       _cQuery  += " WHERE F1_FILIAL = '" + _cFilial + "'"
	    	   _cQuery  += " AND   F1_SERIE = '" + _cSerie + "'"
	    	   _cQuery  += " AND   F1_DOC   = '" + _cDoc + "'"
	    	   _cQuery  += " AND   F1_FORNECE = '" + _cFornece + "'"
	    	   _cQuery  += " AND   F1_LOJA = '" + _cLoja + "'"
		       _cQuery  += " AND   D_E_L_E_T_ = ' '"
	    	   _cQuery  := ChangeQuery(_cQuery)
		       DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSF1", .F., .F. )
	    	   DbSelectArea("TRBSF1")
	           _nValICMSUB := F1_ICMSRET
	           DbCloseArea()
	           
	        	If _nValICMSUB >0
		           _aCampos[13,3]:= '3'
		        Else
		           _aCampos[13,3]:= '0'
		        Endif
	        Endif
            //Alterar o campo 06-COD_SIT para 00 
//            _aCampos[6,3]='00'


            //Alterar o campo 17-IND_FRT 
	           _cFilial :=substr(_aCampos[4,3],4,02)
	           _cDoc    :=substr(_aCampos[9,3],1,9)
	           _cSerie  :=substr(_aCampos[7,3],1,3)
	           _cFornece:=substr(_aCampos[4,3],6,6)
	           _cLoja   :=substr(_aCampos[4,3],12,2)
			   _cQuery  := "SELECT * FROM " + RetSqlName("SFT") 
		       _cQuery  += " WHERE FT_FILIAL = '" + _cFilial + "'"
	    	   _cQuery  += " AND   FT_SERIE = '" + _cSerie + "'"
	    	   _cQuery  += " AND   FT_NFISCAL   = '" + _cDoc + "'"
	    	   _cQuery  += " AND   FT_CLIEFOR = '" + _cFornece + "'"
	    	   _cQuery  += " AND   FT_LOJA = '" + _cLoja + "'"
		       _cQuery  += " AND   D_E_L_E_T_ = ' '"
	    	   _cQuery  := ChangeQuery(_cQuery)
		       DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSFT", .F., .F. )
	    	   DbSelectArea("TRBSFT")
	           _cIndNTFr := FT_INDNTFR
	           DbCloseArea()
	           
	        	If _cIndNTFr = '2' .and. _aCampos[17,3]='1'
		           _aCampos[17,3]:= '2'
		        Endif
            
            
            
	        _cLinha :=GeraLinha(_aCampos) 

		// Alberto - 16/10/12 - Ajusta o arquivo do SPED PIS COFINS, inserindo a Chave da NFe
		ElseIf substr(_cLinha,2,4)='C100'

			_aCampos  := LeCampos(_cLinha)
           _cCliFor :=substr(_aCampos[4,3],1,03)
           _cFilial :=substr(_aCampos[4,3],4,02)
           _cDoc    :=substr(_aCampos[8,3],1,9)
           _cSerie  :=Padr(_aCampos[7,3],3)
           _cFornece:=substr(_aCampos[4,3],6,6)
           _cLoja   :=substr(_aCampos[4,3],12,2)  
           _cChave  :=substr(_aCampos[9,3],1,44)  

           If empty(_cChave)
			   _cQuery  := "SELECT * FROM " + RetSqlName("SF1") 
		       _cQuery  += " WHERE F1_FILIAL = '" + _cFilial + "'"
	    	   _cQuery  += " AND   F1_SERIE = '" + _cSerie + "'"
	    	   _cQuery  += " AND   F1_DOC   = '" + _cDoc + "'"
	    	   _cQuery  += " AND   F1_FORNECE = '" + _cFornece + "'"
	    	   _cQuery  += " AND   F1_LOJA = '" + _cLoja + "'"
		       _cQuery  += " AND   D_E_L_E_T_ = ' '"
	    	   _cQuery  := ChangeQuery(_cQuery)
		       DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSF1", .F., .F. )
	    	   DbSelectArea("TRBSF1")
	           _aCampos[9,3]:= ALLTRIM(F1_CHVNFE)
	           DbCloseArea()

			Endif
            //Alberto -17/10/12- Correcao do campo 13-IND_PGTO 
            _cDataEnt:=substr(_aCampos[11,3],1,02)+"/"+substr(_aCampos[11,3],3,02)+"/"+substr(_aCampos[11,3],5,04)
            If CTOD(_cDataEnt) > CTOD("01/07/12")
               If _aCampos[13,3] =='9'
			      _aCampos[13,3] :='2'
               Endif
            Endif
		    _cLinha := GeraLinha(_aCampos) 

		ElseIf substr(_cLinha,2,4)='0000'
			_aCampos  := LeCampos(_cLinha)
           _cDataIni  :=SUBSTR(_aCampos[6,3],5,4)+SUBSTR(_aCampos[6,3],3,2)+SUBSTR(_aCampos[6,3],1,2)
           _cDataFim  :=SUBSTR(_aCampos[7,3],5,4)+SUBSTR(_aCampos[7,3],3,2)+SUBSTR(_aCampos[7,3],1,2)
            
		// Alberto - 16/10/12 - Correcao no calculo do registro 0111
		ElseIf substr(_cLinha,2,4)='0111'
			_cCFNREC  := strtran(GetMv("MV_CFNREC"),',',"','") //5949,6949,5920,6920,7201 . CFOPS QUE NAO COMPOE A RECEITA NO REGISTRO 0111

			_aCampos  := LeCampos(_cLinha)
           _nCampo2:=VAL(strtran(_aCampos[2,3],',','.')) //REC_BRU_NCUM_TRIB_MI
           _nCampo3:=VAL(strtran(_aCampos[3,3],',','.')) //REC_BRU_ NCUM_NT_MI
           _nCampo4:=VAL(strtran(_aCampos[4,3],',','.')) //REC_BRU_ NCUM_EXP
           _nCampo5:=VAL(strtran(_aCampos[5,3],',','.')) //REC_BRU_CUM
           _nCampo6:=VAL(strtran(_aCampos[6,3],',','.')) //REC_BRU_TOTAL

		   _cQuery  := "SELECT FT_CFOP,FT_CSTPIS,SUM(FT_TOTAL) AS FT_TOTAL FROM " + RetSqlName("SFT") 
	       _cQuery  += " WHERE FT_ENTRADA BETWEEN '" + _cDataIni + "' AND '"+_cDataFim+ "'"
    	   _cQuery  += " AND   FT_VALPIS > 0 "
    	   _cQuery  += " AND   FT_DTCANC   = ' '"
    	   _cQuery  += " AND   FT_TIPOMOV <> 'E'"
    	   _cQuery  += " AND   NOT FT_TIPO IN ('D','B')"
    	   _cQuery  += " AND   NOT FT_CFOP IN('" + _cCFNREC +"')"
	       _cQuery  += " AND   D_E_L_E_T_ = ' '"
	       _cQuery  += " GROUP BY FT_CFOP,FT_CSTPIS  "
    	   _cQuery  := ChangeQuery(_cQuery)
	       DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSFT", .F., .F. )
    	   DbSelectArea("TRBSFT")                  
    	   _nCp2:=0
    	   _nCp3:=0
    	   _nCp4:=0
    	   _nCp5:=0
    	   _nCp6:=0
           While !eof()
              If SubStr(TRBSFT->FT_CFOP,1,1) == "7"  //Exportacao
                 _nCp4+=TRBSFT->FT_TOTAL
                 _nCp6+=TRBSFT->FT_TOTAL
              Elseif TRBSFT->FT_CSTPIS $ "04#05#06#07#08#09" //Aliquota zero
                 _nCp3+=TRBSFT->FT_TOTAL
                 _nCp6+=TRBSFT->FT_TOTAL
              Else
                 _nCp2+=TRBSFT->FT_TOTAL
                 _nCp6+=TRBSFT->FT_TOTAL
              Endif
              skip()
           Enddo
           _aCampos[2,3]:= alltrim(strtran(str(_nCp2),'.',','))
           _aCampos[3,3]:= alltrim(strtran(str(_nCp3),'.',','))
           _aCampos[4,3]:= alltrim(strtran(str(_nCp4),'.',','))
           _aCampos[5,3]:= alltrim(strtran(str(_nCp5),'.',','))
           _aCampos[6,3]:= alltrim(strtran(str(_nCp6),'.',','))
           DbCloseArea()

		   _cLinha := GeraLinha(_aCampos) 

		Endif
	
	Else

		// Felipe (MRC) - 02/03/12 - Ajusta o arquivo do SPED Fiscal, inserindo a Chave da NFe
		If substr(_cLinha,7,1) == "0" .AND. substr(_cLinha,9,1) == "1" .AND.;
		  ( substr(_cLinha,2,4) == 'C100' .OR. substr(_cLinha,2,4) == 'D100' )

			_aCampos  := LeCampos(_cLinha)
			_nPosChv  := Iif(Substr(_cLinha,2,4)='C100',9,10)
			_nPosNumNF:= Iif(Substr(_cLinha,2,4)='C100',8,9)
			_cFornec  := Substr(_aCampos[4,3],6,8)
			_cFilial  := Substr(_aCampos[4,3],4,2)
			_cSerNF   := Padr(_aCampos[7,3],3)
			_cNumNF   := Padr(_aCampos[_nPosNumNF,3],9)

			dbSelectArea("SF1")
			dbSetOrder(1)
			If dbSeek( xFilial("SF1") + _cNumNF + _cSerNF + _cFornec ) .AND. !Empty(SF1->F1_CHVNFE)
				_aCampos[_nPosChv,3] := SF1->F1_CHVNFE
				_cLinha := GeraLinha(_aCampos) 
			EndIf

		Endif
	
	EndIf
	
	_cLinha+=&_cEol
	FWRITE(_cOutfile, _cLinha, LEN(_cLinha))
    ft_fskip()
	
Enddo

ft_fuse()

FCLOSE(_cOutfile)

Close(oLeTxt)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบFuncao    ณ VALPERG     บ Autor ณ Luis Alberto                             บ Data ณ SET/2011 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ                                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ                                                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function VALPERG(_cPerg)

_cAlias  := Alias()
_cPerg    := PADR(_cPerg,10)
aRegs    := {}
dbSelectArea("SX1")
dbSetOrder(1)
aAdd(aRegs,{_cPerg,"01","Arquivo origem    ?","","","mv_ch1","C",50,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","DIR",""})
aAdd(aRegs,{_cPerg,"02","Arquivo destino   ?","","","mv_ch2","C",50,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","DIR",""})
aAdd(aRegs,{_cPerg,"03","Funcใo do Arquivo ?","","","mv_vh3","N",1 ,0,0,"C","","mv_par03","Sped Pis/Cofins","","","","","Sped Fiscal","","","","","","","","","","","","","","","","","","","","","","","",""})
For i := 1 to Len(aRegs)
	If !dbSeek(_cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j := 1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
	EndIf
Next
dbSelectArea(_cAlias)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบFuncao    ณ LeCampos    บ Autor ณ Luis Alberto                             บ Data ณ FEV/2012 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ                                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ                                                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function LeCampos(_cLinha)

//Identificar posicao dos campos
_cLinha:=_cLinha
_nPosIni :=0
_nPosFim :=0
_aCampos :={}

For _n := 1 to Len(_cLinha)
	If substr(_cLinha,_n,1) ='|'
		If _nPosIni =0
			_nPosIni:= _n+1
		Else
			_nPosFim:=_n
			_cCampo := substr(_cLinha,_nPosIni,(_nPosFim-_nPosIni))
			AAdd(_aCampos, {_nPosIni,_nPosfim,_cCampo})
			_nPosIni := _n+1
			_nPosFim := 0
		Endif
	Endif
Next
Return(_aCampos)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบFuncao    ณ Geralinha   บ Autor ณ Luis Alberto                             บ Data ณ FEV/2012 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ                                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ                                                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GeraLinha(_aCampos)

_aCampos:=_aCampos  
_cLinha:= '|'
For _n:=1 to Len(_aCampos)
	_cLinha+=_aCampos[_n,3]+'|'
Next

Return(_cLinha)