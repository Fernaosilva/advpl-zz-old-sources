#INCLUDE "LOJA530.CH"
#INCLUDE "PROTHEUS.CH"

Static oTempTbl1	:= Nil 	//Objeto tabela temporaria
Static oTempTbl2	:= Nil 	//Objeto tabela temporaria
Static oTempTbl3	:= Nil 	//Objeto tabela temporaria
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA530   ºAutor  ³Marcio Lopes        º Data ³  23/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Esta funcao tem como objetivo gerar o arquivo magnetico comº±±
±±º          ³ as informacoes de produtos.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJA530()
Local lOpcao    := 0				// Opcao selecionada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - SmartClient HTML³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction ("LjChkHtml")
	If LjChkHtml()
		FwAvisoHtml()
		Return
	EndIf
EndIf	


// ### "Geração de Arquivo Eletrônico" ### " Este programa ira gerar um arquivo texto, com as informacoes necessarias dos produtos/serviços "
// ### "Cancelar" ### "Parâmetros" ### "Gera Arquivo"
lOpcao := Aviso( STR0006, STR0007, {STR0008, STR0010 } )

do Case
	Case lOpcao == 1
		Return( .F. )
	Case lOpcao == 2
		LJGeraTxt()
EndCase

If( ValType(oTempTbl1) == "O")
  oTempTbl1:Delete()
  FreeObj(oTempTbl1)
  oTempTbl1 := Nil
EndIf
If( ValType(oTempTbl2) == "O")
  oTempTbl2:Delete()
  FreeObj(oTempTbl2)
  oTempTbl2 := Nil
EndIf
If( ValType(oTempTbl3) == "O")
  oTempTbl3:Delete()
  FreeObj(oTempTbl3)
  oTempTbl3 := Nil
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA530   ºAutor  ³Marcio Lopes        º Data ³  23/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama a funcao de geracao do arquivo.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA530                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJGeraTxt()

// "Tabela de Produtos"
Processa( {|| LJRunProc() } , STR0001)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA530   ºAutor  ³Marcio Lopes        º Data ³  23/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o arquivo com as informacoes necessarias.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA530                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJRunProc()

Local cInd17  	:= ""						// Indice do arquivo
Local cLinha  	:= ""						// Linha do arquivo com a string
Local cArq    	:= ""          				// Arquivo temporário
Local cCGCM	  	:= ""						// CGC do cleinte
Local cInscrE 	:= ""						// Inscrição estadual
Local cInscrM 	:= "" 						// Inscricao estadual
Local cRazao  	:= ""						// Razão Social
Local nTot	  	:= 0						// Total de registros
Local aReg	  	:= {}						// Array com os arquivos
Local aLin	  	:= {}						// Array da linha
Local nI		:= 0						// Variavel do FOR
Local nTamB1PRV1:= TAMSX3("B0_PRV1")[1]  	// Tamanho do campo B1_PRV1
Local nDecB1PRV1:= TAMSX3("B0_PRV1")[2]  	// Decimal do campo B1_PRV1
Local cVlrAliq	:='1700'                 	//Valor da aliquota
Local cTipProd	:=''                     	//Tributação do Produto
Local cTesPdr	:= SuperGetMv("MV_TESSAI",,"501")
Local cAliqPdr	:= SuperGetMv("MV_ICMPAD",,18)

/* Cria arquivo temporario para o Registro P1 */
cInd17 := CriaTrab( NIL , .F. )
//Cria tabela temporaria
oTempTbl1 := LjCrTmpTbl("P1", { { "CODIGO", "C", 8, 9}, { "LINHA", "C", 94, 0} })
IndRegua("P1", cInd17, "CODIGO" , , , STR0004 ) //"Selecionando arquivos...Aguarde!"

/* Cria arquivo temporario para o Registro P2 */
cArqP2 := CriaTrab( Nil, .F. )
//Cria tabela temporaria
oTempTbl2 := LjCrTmpTbl("P2", {{ "LINHA", "C", 103, 0}})

/* Cria arquivo temporario para o Registro P9 */
cArqP9 := CriaTrab( Nil, .F. )
//Cria tabela temporaria
oTempTbl3 := LjCrTmpTbl("P9", {{ "LINHA", "C", 82, 0}})

/* Registro Tipo P1 - IDENTIFICAÇÃO DO ESTABELECIMENTO USUÁRIO DO ECF */
cCGCM    := TiraCarac(SM0->M0_CGC)
cInscrE  := TiraCarac(SM0->M0_INSC)
cInscrM  := PadL(TiraCarac(SM0->M0_INSCM), 14, "0" ) // colocar aqui IM do cliente
cRazao   := PadR(SM0->M0_NOMECOM, 50)
cLinha   := "P1" + cCGCM + cInscrE + cInscrM + cRazao
LJGrvItem(cLinha, "P1")

nCont := 0
dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1") , .T. )
While !SB1->(Eof()) 
	IncProc()   
    /* Registro Tipo P2 - RELAÇÃO DE MERCADORIAS E SERVIÇOS */
    dbSelectArea("SF4")
    SF4->(dbSetOrder(1))
    If !Empty(SB1->B1_TS)
    	SF4->(dbSeek(xFilial("SB1")+SB1->B1_TS))
    Else
    	SF4->(dbSeek(xFilial("SB1")+cTesPdr))
    End	
    cTipProd := SF4->F4_LFICM
    
    dbSelectArea("SB0")
    SB0->(dbSetOrder(1))
    SB0->(dbSeek(xFilial("SB1")+SB1->B1_COD))
    If cTipProd == 'O'
    	cTipProd := 'F'
    EndIf	
    cVlrAliq := SB1->B1_PICM
    If Empty(cVlrAliq)
    	cVlrAliq := cAliqPdr 
    EndIf	
    If SF4->F4_LFICM == 'T'
    	cTipProd := cTipProd + AllTrim(Str(cVlrAliq,2))
    Else
    	cTipProd := cTipProd + '00'	
    EndIf	                                           
    If !Empty(SB1->B1_CODBAR)
	    cLinha := 	"P2" 				+ cCGCM + PadL(SB1->B1_CODBAR, 14)	+ PadR(SB1->B1_DESC, 50)  + ;
	    			PadR(SB1->B1_UM, 6)	+ cTipProd 				+ LJRetNum(SB0->B0_PRV1, nTamB1PRV1, nDecB1PRV1)
	Else
	    cLinha := 	"P2" 				+ cCGCM + PadL(SB1->B1_COD, 14)	+ PadR(SB1->B1_DESC, 50)  + ;
    				PadR(SB1->B1_UM, 6)	+ cTipProd 				+ LJRetNum(SB0->B0_PRV1, nTamB1PRV1, nDecB1PRV1)
    EndIf
    nCont := nCont + 1
    LJGrvItem(cLinha, "P2")
    SB1->(dbSkip())
    dbSelectArea("SB1")
Enddo

cArq := GetClientDir() + "TABPRO.TXT"
If File(cArq)
	FErase(cArq)
Endif

/* Registro Tipo P9 - RELAÇÃO DE MERCADORIAS E SERVIÇOS */
xNil := MsFCreate(cArq,0)
aReg := {"P1", "P2", "P9"}
aLin := AFill(Array(Len(aReg)),0)
nTot := 0
cTP9 := "P9" + cCGCM + cInscrE + LJRetNum(nCont,6 ,0 )
ProcRegua(nTot)
For nI := 1 To Len(aReg)
	dbSelectArea(aReg[nI])
    dbGoTop()
    While !Eof()
    	IncProc(STR0005) // "Gerando TXT..."
        cLinha := (aReg[nI])->LINHA
        FWrite(xNil, cLinha + CHR(13) + CHR(10))
        dbSkip()
    Enddo
Next

FWrite(xNil, cTP9 + CHR(13) + CHR(10))
FClose(xNil)
   
dbSelectArea("SB1")
dbCloseArea()
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA530   ºAutor  ³Marcio Lopes        º Data ³  23/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tira caracteres da string.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - Expressao a ser tratada pela funcao                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Retorna a string sem os caracteres desejados.      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA530                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TiraCarac(cCarac)

Local cRet := cCarac
Local nTam := Len(cCarac)
   
cRet := StrTran(cRet,"-","")
cRet := StrTran(cRet,"/","")
cRet := StrTran(cRet,".","")
cRet := StrTran(cRet,"(","")
cRet := StrTran(cRet,")","")
cRet := cRet + Space(nTam - Len(cRet))

Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA530   ºAutor  ³Marcio Lopes        º Data ³  23/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ ExpN1 - Campo do arquivo                                   º±±
±±º          ³ ExpN2 - Tamanho do campo                                   º±±
±±º          ³ ExpN3 - Tamanho do decimal do campo                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC  - Retona uma string                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA530                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJRetNum(nCampo, nTam, nDec)

Local cRet		// Retorno da funcao
   
cRet := StrZero(nCampo * If(nDec==Nil, 1, 10**nDec), nTam)

Return(cRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA530   ºAutor  ³Marcio Lopes        º Data ³  23/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava o registro no arquivo                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - Registro a ser gravado                             º±±
±±º          ³ ExpC2 - Aruivo a ser utilizado                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJGrvItem(cLinha, cTRB)

Local cAlias := Alias()
dbSelectArea(cTRB)
RecLock(cTRB,.T.)
(cTRB)->LINHA := cLinha
MsUnLock()
dbSelectArea(cAlias)
Return Nil
