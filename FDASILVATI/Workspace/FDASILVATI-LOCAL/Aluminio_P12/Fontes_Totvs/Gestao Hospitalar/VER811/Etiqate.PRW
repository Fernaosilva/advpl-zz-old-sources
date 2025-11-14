#INCLUDE "TOPCONN.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณETIQATE   บAutor  ณClaudio Muchiutti   บ Data ณ  01/06/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIra gerar um relatorio/etiqueta com os dados do paciente    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico para Hospital Santana                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ETIQATE()

cQtdEtiq := 1                                                 

If AllTrim(Upper(FunName()))=="HSPAHM01"
  Define MsDialog oDlgqtd Title "Emissใo de Etiquetas " From 0,0 TO 130,400 Pixel
  Define sButton From 040, 060 Type 1 Action {|| nOpcaP := .T., oDlgqtd:End()} Enable
  Define sButton From 040, 130 Type 2 Action {|| nOpcaP := .F., oDlgqtd:End()} Enable
  @  020,010 Say OemtoAnsi("Quantidade de Etiquetas ") Of oDlgqtd Pixel COLOR CLR_BLUE
  @  020,080 MsGet oQtdEtiq Var cQtdEtiq Picture "@E 9999" Size 20,4  Of oDlgqtd Pixel COLOR CLR_BLACK
  Activate MsDialog oDlgqtd Centered //ON INIT (EnchoiceBar(oDlg,{|| oDlg:End(),nOpcaP := 1},{|| oDlg:End() }))
  If nOpcaP == .T.
     mv_par02 := cQtdEtiq
  ElseIf nOpcaP == .F.
         mv_par02 := 1
  EndIf
  mv_par01 := GAD->GAD_REGATE
Else
   Private cPerg := "ETIQAT"
   //EndIf
   GeraX1()//Gerando o registro dentro do arquivo SX1
   Pergunte(cPerg,.F.)
   mv_par01:= GAD->GAD_REGATE
   If !Pergunte(cPerg,.T.)//Imprimindo a pergunta na tela
    	Return
   EndIf
EndIf
DbSelectArea("GAD")
DbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPesquisando se o numero de atendimento informado esta no Banco de Dados  ณ
//ณTabela GAD                                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If DbSeek(xFilial("GAD") + AllTrim(mv_par01))//Realizando as demais pesquisas
	RELREQ()//Funcao que ira imprimir o relatorio
Else
	MsgStop("Numero de Atendimento nใo encontrado")
	Return
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RELREQ   บAutor  ณClaudio Muchiutti   บ      ณ  01/06/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que ira gerar o relatorio                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RELREQ()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1         := ""
Local cDesc2         := ""
Local cDesc3         := ""
Local cPict          := ""                                          
Local titulo         := "Etiquetas"
Local nLin           := 80

Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd           := {}
Local cIdade         := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "ETIQATE" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ETIQATE" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cFisGer      := GETMV("MV_MCONTAB")

cImpNorm   := Chr(18)                   //             impressora ฤ normal
cImpComp   := Chr(15)                   //             comprimido
cImpExp    := Chr(27)                   //             expandido
cImpNeg    := Chr(27)+Chr(69)          //             negrito
cImpCneg   := Chr(27)+Chr(70)          //             cancela negrito
cImpOn     := Chr(17)                   //             onฤline
cImpOff    := Chr(19)                   //             offฤline
cImpReset  := Chr(27) + "@"             //             reset
cImp8      := Chr(27) + Chr(48)
L8POLON    := Chr(27) + "0"

Private cString := "GAD"

DbSelectArea("GAD")
DbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RUNREPORT(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUNREPORT บAutor  ณClaudio Muchiutti   บ Data ณ  01/06/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que ira imprimir o relatorio                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RUNREPORT(Cabec1,Cabec2,Titulo,nLin)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis Locais                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local nPosicao   := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

nLin := 0 // Define a linha de impressao
SetRegua(RecCount())

While !Eof() .and. xFilial("GAD") == GAD->GAD_FILIAL .and.GAD->GAD_REGATE = mv_par01

DbSelectArea("GBH")
DbSetOrder(1)

DbSelectArea("GA9")
DbSetOrder(1)
	
DbSelectArea("SRA")
DbSetOrder(1)
	        
DbSelectArea("GB2")

cInd := CriaTrab(NIL,.F.)
IndRegua("GB2",cInd,"GB2_FILIAL+GB2_REGARN",,,"Selec.Registros") 	

Private cLayout



	For i := 1 to mv_par02
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Imprime os dados da etiqueta                                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		

        If GAD->GAD_ATENDI = "0" // Internacao

    		@ prow()+0,00 Psay cImpNorm
            @ nLin, 00 Psay Chr(27) + 'M' + Chr(27)+'E'
            @ nLin, 00 Psay Chr(27) + 'M' + Chr(27)+'E' + GAD->GAD_NOME
   		    @ nLin, 00 Psay Chr(27)+'F'
   		    @ nLin, 00 Psay Chr(27)+'0'   
            nLin ++
            Posicione("GBH",1,xFilial("GAD") + GAD->GAD_REGGER,"")
            @ nLin, 00 Psay cImpComp
   			nLin ++
			cIdade := HS_DifData(GBH->GBH_DTNASC, DDATABASE)
			@ nLin, 00 Psay "DI  : " + DtoC(GAD->GAD_DATATE) + "  HI: " + GAD->GAD_HORATE + "      Idade: " +  StrZero(cIdade[1], 2) + " ano(s) " + StrZero(cIdade[2], 2) + " meses " + StrZero(cIdade[3], 2) + " dia(s) " + "   DT.NAS.: " + Dtoc(GBH->GBH_DTNASC) + "   AUT: " + cUserName
//			@ nLin, 00 Psay "DI  : " + DtoC(GAD->GAD_DATATE) + "  HI: " + GAD->GAD_HORATE + "      Idade: " + AllTrim(str(HS_DifData(GBH->GBH_DTNASC, GAD->GAD_DATATE))) + " Anos"
			nLin ++
			@ nlin, 00 Psay "RH  : " + GAD->GAD_REGATE + "  Nr.PRONT: " + GAD->GAD_REGGER + "  UNID:" + GAD->GAD_CCUINT
			nLin ++                     
			@ nLin, 00 Psay "TIT : " + AllTrim(GAD->GAD_TITCON) + " - " + GAD->GAD_NRCART
			nLin ++
			@ nLin, 00 Psay "DE  : " + DtoC(dDataBase)
			nlin ++
            @ nLin, 00 Psay cImpNorm + Chr(27)+'E' + "DR(A). " + AllTrim(Posicione("SRA",11,xFilial("GAD") + GAD->GAD_CODCRM,"RA_NOME"))
		    @ nLin, 00 Psay Chr(27)+'F'
			nLin ++                    
			@ nLin, 00 Psay cImpComp
			@ nLin, 00 Psay "CONV: " + AllTrim(Posicione("GA9",1,xFilial("GAD") + GAD->GAD_CODCON,"GA9_NOME")) + "   " + GAD->GAD_QUAINT + "/" + GAD->GAD_LEIINT + Chr(27)+'F' + cImpComp
			nLin ++
			@ nLin, 00 Psay "AUT : " + cUserName 
			@ nLin, 31 Psay Posicione("SX5",1,xFilial("SX5")+"TL"+GAD->GAD_TIPACO,"X5_DESCRI")
            nLin ++                                     
            nLin ++
            nLin ++
            nLin ++
            @ nLin, 00 Psay Chr(27) + 'M' + Chr(27)+'E'
    		@ prow()+0,00 Psay cImpNorm

		ElseIf GAD->GAD_ATENDI <> "0" .AND. GAD->GAD_ATENDI <> "6" // # Internacao e # de Recem-nascido

    		@ prow()+0,00 Psay cImpComp + Chr(27) + 'M' +  Chr(27) + '0'
			@ nLin, 00 Psay "NOME : " + AllTrim(GAD->GAD_NOME) + " - " + GAD->GAD_REGATE
			nLin ++
			@ nlin, 00 Psay "CONV : " + AllTrim(Posicione("GA9",1,xFilial("GAD") + GAD->GAD_CODCON,"GA9_NOME"))
			nLin ++                     
			@ nLin, 00 Psay "DT.AT: " + DtoC(GAD->GAD_DATATE) + " HR.AT.: " + GAD->GAD_HORATE + "  -  " + DtoC(dDataBase)
			nLin ++
			@ nLin, 00 Psay "MED  : " + AllTrim(Posicione("SRA",11,xFilial("GAD") + GAD->GAD_CODCRM,"RA_NOME")) + " - " + Posicione("SX5",1,xFilial("SX5")+"EM"+GAD->GAD_CODESP,"X5_DESCRI")
			nlin ++						                                                                                                  
            @ nLin, 00 Psay "TIT  : " + GAD->GAD_TITCON
			nLin ++                    
			@ nLin, 00 Psay "END  : " + AllTrim(Posicione("GBH",1,xFilial("GAD") + GAD->GAD_REGGER,"GBH_END")) + ", " + GBH->GBH_NUM
			nLin ++
			@ nLin, 00 Psay "BAIR : " + AllTrim(Posicione("GBH",1,xFilial("GAD") + GAD->GAD_REGGER,"GBH_BAIRRO")) + " - " + AllTrim(GBH->GBH_MUN) + "-" + GBH->GBH_EST
			nLin ++
			@ nLin, 00 Psay "EMPR : " + GAD->GAD_CODEMP + " - " + AllTrim(Posicione("GAE",1,xFilial("GAD") + GAD->GAD_CODEMP,"GAE_NOME")) 
			nLin ++
//			@ nLin, 00 Psay "IDADE: " + AllTrim(Str(HS_DifData(GBH->GBH_DTNASC, GAD->GAD_DATATE))) + " Anos"  + "   DT.NAS.: " + Dtoc(GBH->GBH_DTNASC) + "   AUT: " + cUserName
			cIdade := HS_DifData(GB2->GB2_DTNASC, DDATABASE)
			@ nLin, 00 Psay "IDADE: " +  StrZero(cIdade[1], 2) + " ano(s) " + StrZero(cIdade[2], 2) + " meses " + StrZero(cIdade[3], 2) + " dia(s) " + "   DT.NAS.: " + Dtoc(GB2->GB2_DTNASC) + "   AUT: " + cUserName
			nLin ++
          If cFisGer = "CON" 			
			@ nLin, 00 Psay "LOCAL: " + AllTrim(GAD->GAD_CCUINT) + " - " + AllTrim(Posicione("SI3",1,xFilial("GAD") + GAD->GAD_CCUINT,"I3_DESC"))
			nLin ++
			nLin ++			
			nLin ++			
		  ElseIf cFisGer = "CTB"
			@ nLin, 00 Psay "LOCAL: " + AllTrim(GAD->GAD_CCUINT) + " - " + AllTrim(Posicione("CTT",1,xFilial("GAD") + GAD->GAD_CCUINT,"CTT_DESC01"))
			nLin ++
			nLin ++			
			nLin ++			
		  EndIf                 
      		@ nLin,00 Psay cImpComp + Chr(27) + 'M' +  Chr(27) + '0'


	    ElseIf GAD->GAD_ATENDI == "6" // Recem-Nascido

        Define MsDialog oDlgperg TITLE "Emissใo de Etiquetas de Recem-Nascidos" From 0,0 TO 130,400 Pixel
        Define sButton From 040, 060 Type 1 Action {|| nOpcaP := .T., oDlgperg:end()} Enable
        Define sButton From 040, 130 Type 2 Action {|| nOpcaP := .F., oDlgperg:end()} Enable
        @ 020, 044 Say OemToAnsi("Deseja emitir no lay-out de") Size 100, 009 OF oDlgperg PIXEL COLOR CLR_RED      
        @ 020, 110 Say OemToAnsi("Recem-Nascidos ?") Size 100, 009 OF oDlgperg PIXEL COLOR CLR_RED
        Activate MsDialog oDlgperg Centered //ON INIT (EnchoiceBar(oDlg,{|| oDlg:End(),nOpcaP := 1},{|| oDlg:End() }))
        If nOpcaP == .T.
           cLayout := "SIM"
        ElseIf nOpcaP == .F.
           cLayout := "NAO"
        EndIf

        If cLayout = "SIM" 
    		@ prow()+0,00 Psay cImpComp + Chr(27) + 'M' +  Chr(27) + '0'
			nLin ++
			@ nLin, 00 Psay "PAC.   : " + AllTrim(GAD->GAD_NOME)
			nLin ++
			DbSelectArea("GB2")        
			DbSeek(xFilial("GB2") + GAD->GAD_REGATE)
			@ nlin, 00 Psay "DT.NAS : " + DtoC(GB2->GB2_DTNASC)
			nLin ++                     
            @ nLin, 00 Psay "END.   : " + AllTrim(Posicione("GBH",1,xFilial("GAD") + GAD->GAD_REGGER,"GBH_END")) + ", " + GBH->GBH_NUM
			nLin ++
			If !EMPTY(GBH->GBH_BAIRRO)
			@ nLin, 00 Psay "BAIRRO : " + AllTrim(Posicione("GBH",1,xFilial("GAD") + GAD->GAD_REGGER,"GBH_BAIRRO")) + "   MUN: " + AllTrim(GBH->GBH_MUN) + "-" + GBH->GBH_EST + "  " + GBH->GBH_CEP
			ELSE 
            @ nLin, 00 Psay "MUNIC. : " + AllTrim(Posicione("GBH",1,xFilial("GAD") + GAD->GAD_REGGER,"GBH_MUN")) +  "-" + GBH->GBH_EST + "  " + GBH->GBH_CEP
            EndIf
			nlin ++               
			If GB2->GB2_SEXO = "0"
            @ nLin, 00 Psay "SEXO   : " + "MAS" + "   PESO: " + AllTrim(STR(GB2->GB2_PESO)) + "   ALT.: " + AllTrim(STR(GB2->GB2_ALTURA))
            ElseIf GB2->GB2_SEXO = "1"
            @ nLin, 00 Psay "SEXO   : " + "FEM" + "   PESO: " + AllTrim(STR(GB2->GB2_PESO)) + "   ALT.: " + AllTrim(STR(GB2->GB2_ALTURA))
			EndIf
            nLin ++                    
			@ nLin, 00 Psay "RH     : " + GAD->GAD_REGATE + "   NR.PRONT: " + GB2->GB2_REGATE + "   UNID: " + GAD->GAD_CCUINT
			nLin ++
			@ nLin, 00 Psay "DATA   : " + Dtoc(dDataBase) + " - " + GAD->GAD_HORATE
			nLin ++
			@ nLin, 00 Psay "AUT    : " + cUserName
			nLin ++
			nLin ++
			nLin ++
			nLin ++
          	@ nLin,00 Psay cImpComp + Chr(27) + 'M' +  Chr(27) + '0'
		  
		  ElseIf cLayOut = "NAO"
          
        	@ prow()+0,00 Psay cImpNorm
            @ nLin, 00 Psay Chr(27) + 'M' + Chr(27)+'E'
            @ nLin, 00 Psay Chr(27) + 'M' + Chr(27)+'E' + GAD->GAD_NOME
   		    @ nLin, 00 Psay Chr(27)+'F'
   		    @ nLin, 00 Psay Chr(27)+'0'   
            nLin ++
            Posicione("GBH",1,xFilial("GAD") + GAD->GAD_REGGER,"")
            @ nLin, 00 Psay cImpComp
   			nLin ++
			cIdade := HS_DifData(GB2->GB2_DTNASC, DDATABASE)
			@ nLin, 00 Psay "DI  : " + DtoC(GAD->GAD_DATATE) + "  HI: " + GAD->GAD_HORATE + "      Idade: " +  StrZero(cIdade[1], 2) + " ano(s) " + StrZero(cIdade[2], 2) + " meses " + StrZero(cIdade[3], 2) + " dia(s) " + "   DT.NAS.: " + Dtoc(GB2->GB2_DTNASC) + "   AUT: " + cUserName
//			@ nLin, 00 Psay "DI  : " + DtoC(GAD->GAD_DATATE) + "  HI: " + GAD->GAD_HORATE + "      Idade: " + AllTrim(str(HS_DifData(GBH->GBH_DTNASC, GAD->GAD_DATATE))) + " Anos"
			nLin ++
			@ nlin, 00 Psay "RH  : " + GAD->GAD_REGATE + "  Nr.PRONT: " + GAD->GAD_REGGER + "  UNID:" + GAD->GAD_CCUINT
			nLin ++                     
			@ nLin, 00 Psay "TIT : " + AllTrim(GAD->GAD_TITCON) + " - " + GAD->GAD_NRCART
			nLin ++
			@ nLin, 00 Psay "DE  : " + DtoC(dDataBase)
			nlin ++
            @ nLin, 00 Psay cImpNorm + Chr(27)+'E' + "DR(A). " + AllTrim(Posicione("SRA",11,xFilial("GAD") + GAD->GAD_CODCRM,"RA_NOME"))
   		    @ nLin, 00 Psay Chr(27)+'F'
			nLin ++                    
			@ nLin, 00 Psay cImpComp
			@ nLin, 00 Psay "CONV: " + AllTrim(Posicione("GA9",1,xFilial("GAD") + GAD->GAD_CODCON,"GA9_NOME")) + "   " + GAD->GAD_QUAINT + "/" + GAD->GAD_LEIINT
			nLin ++
			@ nLin, 00 Psay "AUT : " + cUserName
            nLin ++                                     
            nLin ++
            nLin ++
            nLin ++
            @ nLin, 00 Psay Chr(27) + 'M' + Chr(27)+'E'
    		@ prow()+0,00 Psay cImpNorm
		  EndIf	
		EndIf	
				
				If lAbortPrint
					@nLin,00 Psay "*** CANCELADO PELO OPERADOR ***"
					Exit
				EndIf
				DbSkip() // Avanca o ponteiro do registro no arquivo
			
				
		
	Next
	DbSelectArea("GAD")
	DbSkip()
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	Set Printer To 
	OurSpool(wnrel)
EndIf
SetPgEject(.F.) 
MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGERAX1    บAutor  ณIDE                 บ Data ณ  01/06/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao a qual gerara o registro do arquivo SX1              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GERAX1()

_sAlias := Alias()
DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01","Nr.Atendimento     ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","GAD",""})
AADD(aRegs,{cPerg,"02","Quant.de copias    ?","","","mv_ch2","N",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
	EndIf
Next

DbSelectArea(_sAlias)

Return