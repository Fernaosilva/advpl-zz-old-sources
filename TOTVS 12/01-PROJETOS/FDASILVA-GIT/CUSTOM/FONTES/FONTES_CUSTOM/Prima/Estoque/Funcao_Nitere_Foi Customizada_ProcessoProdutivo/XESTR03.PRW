#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#include "Ap5Mail.ch"





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO21    บ Autor ณ AP6 IDE            บ Data ณ  23/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿



/*/
User Function XESTR03()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Simula necessidade de componentes de Ordem de Producao."
Local cPict         := ""
Local titulo       	:= "Listagem de simulacao de necessidade de componentes"
Local nLin         	:= 80

Local Cabec1       	:= ""
Local Cabec2       	:= ""
Local imprime      	:= .T.

Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 132
Private tamanho     := "M"
Private nomeprog    := "XESTR03" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 15
Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "XESTR03" // Coloque aqui o nome do arquivo usado para impressao em disco
private nEstru    	:= 0

Private cString 	:= "SB1"
private cPerg      	:= "ESTR02    "

private aArray		:= {}

private aEstoque	:= {}
private aSimula		:= {}

dbSelectArea("SB1")
dbSetOrder(1)

AjustaSX1()

Pergunte(cPerg,.T.)

// forma nova de perguntas
// Parametros do relatorio
// mv_par01:    Codigo da Pe็a
// mv_par02:    Quantidade a ser simulada para producao
// mv_par03:    Nivel da estrutura que sera exibido
// mv_par04:    Exibe apenas componentes em falta
// mv_par05:    Almoxarifado
// mv_par06:    Tipo Material 1-importa. 2-nacional  3-Ambos

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,{},.T.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

Processa({|lEnd|Monta_Base() })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,aArray) },Titulo)

////////////////
// PRIMA ATUA //
////////////////


FwMsgRun( ,{|| Fun120CriaTemporarios() }, , "Processa Estrutura BaseFile " + substr(cUsuario,7,15) )
FwMsgRun( ,{|| Fun327PreparaStru() }, , "01-Avaliando Componentes Necessidade " + substr(cUsuario,7,15) )	
FwMsgRun( ,{|| Fun587ExibeResultado() }, , 	"Resultado Avalia " + substr(cUsuario,7,15) )




Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO21    บAutor  ณMicrosiga           บ Data ณ  05/23/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿




*/
static function Monta_Base()
local nNivel		:= 0
local aArray		:= {}
//local aEstrutura 	:= Estrut(MV_par01)
local cProduto		:= ''
local cQuery		:= ''
local cAlias		:= 'TRB_SB2'

cQuery := "SELECT DISTINCT B2_COD, "
cQuery += "CASE WHEN SB2.B2_QATU IS NULL THEN 0 ELSE SB2.B2_QATU-SB2.B2_QEMP END AS B2_SALDO, "
cQuery += "CASE WHEN SB2.B2_SALPEDI IS NULL THEN 0 ELSE SB2.B2_SALPEDI END AS B2_SALPEDI, "
cQuery += "CASE WHEN SB2.B2_NAOCLAS IS NULL THEN 0 ELSE SB2.B2_NAOCLAS END AS B2_NAOCLAS  "
cQuery += "FROM "+retsqlname("SB2") + " SB2 "
cQuery += " INNER JOIN "+retsqlname("SB1")+" SB1 ON SB1.B1_COD = SB2.B2_COD AND SB1.D_E_L_E_T_ <> '*' "
cQuery += " AND SB1.B1_FILIAL = '"+xFILIAL("SB1")+"' "  
cQuery += Iif(MV_Par06 == 1, " AND (SB1.B1_ORIGEM = '1' OR SB1.B1_ORIGEM = '4')", Iif(MV_Par06 == 2," AND (SB1.B1_ORIGEM <> '1') AND (SB1.B1_ORIGEM <> '4')",""))
cQuery += " WHERE SB2.B2_LOCAL = '"+mv_par05+"' "
cQuery += " AND SB2.D_E_L_E_T_ <> '*' AND SB2.B2_FILIAL = '"+xFILIAL("SB2")+"' "

TCQUERY cQuery ALIAS &cAlias NEW

dbSelectArea(cAlias) //Result Set de Query com dados de movimentacao ja pre-compilados
dbgotop()
While !Eof()
    
    AADD( aEstoque, {	B2_COD,;
						B2_SALDO,;
						B2_SALPEDI,;
						B2_NAOCLAS} )
    
    dbSkip()
    
Enddo
dbCloseArea()

dbSelectArea("SG1")
dbSetOrder(1)

procRegua(LastRec())

Set SoftSeek On
dbSeek(xFilial("SG1")+mv_par01)
Set SoftSeek Off

While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+mv_par01

	If lEnd
		MsgInfo(cCancel,"Fim")
		Exit
	EndIf

	cProduto := G1_COD
	nNivel   := 2
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+cProduto)

	Incproc()

	MR225Expl(	cProduto,;
				IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
				nNivel,;
				RetFldProd(SB1->B1_COD,"B1_OPC"),;
				IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
				SB1->B1_REVATU)

    dbskip()

	dbSelectArea("SG1")
EndDo

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณXESTR03   บAutor  ณMicrosiga           บ Data ณ  05/23/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MR225Expl(cProduto,nQuantPai,nNivel,cOpcionais,nQtdBase,cRevisao)
LOCAL nReg			:= 0
local nQuantItem	:= 0
LOCAL nX        	:= 0
LOCAL aAreaSB1		:={}
LOCAL cAteNiv   	:= If(alltrim(str(mv_par03))='',"999",str(mv_par03,3)) 
LOCAL cComp
local nNecessidade  := 0
local nPos			:= 0

dbSelectArea("SG1")
While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+cProduto
	nReg       := Recno()
	nQuantItem := ExplEstr(nQuantPai,,cOpcionais,cRevisao)
	dbSelectArea("SG1")
	
	If nNivel <= Val(cAteNiv) // Verifica ate qual Nivel devera ser impresso
		
		If ((QtdComp(nQuantItem,.T.) > QtdComp(0) )) .And. (QtdComp(nQuantItem,.T.) # QtdComp(0,.T.))

			dbSelectArea("SB1")
			dbSeek(xFilial("SB1")+sg1->g1_comp)
			
			dbSelectArea("SG1")
			
			nPos := 0
			nPos := ASCAN(aEstoque, {|x| alltrim(x[1]) == alltrim(sg1->g1_comp)})
			
			nNecessidade	:= (nQuantPai * sg1->g1_quant) * mv_par02
		
			AADD(aSimula, {	StrZero(nNivel,2),;                     		//Nivel
							SUBSTR(sg1->g1_comp, 1,15),;           		 	//Componente
							SUBSTR(sb1->b1_desc, 1,34),; 					//Descricao
							sb1->b1_um,; 									//Unidade
							sb1->b1_tipo,; 						   			//Tipo
							nNecessidade,;                         		 	//Necessidade
							if(nPos==0,0,aEstoque[nPos,2]),;				//DISPONIBILIDADE;
							if(nPos==0,0,If(aEstoque[nPos,2]-nNecessidade < 0, (aEstoque[nPos,2]-nNecessidade)*(-1), 0)),;    			//FALTA;
							if(nPos==0,0,If(aEstoque[nPos,3]<0,0,aEstoque[nPos,3])),;    //Saldo em Pedido de Compras
							if(nPos==0,0,If(aEstoque[nPos,4]<0,0,aEstoque[nPos,4]))})   //Saldo a Classificar
	
			If nPos # 0
				aEstoque[nPos,2] -= nNecessidade
				aEstoque[nPos,3] -= nNecessidade
				aEstoque[nPos,4] -= nNecessidade
			Endif
	
			//SB1->(dbSeek(xFilial("SB1")+SG1->G1_COMP))  
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se existe sub-estrutura                ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("SG1")
			if dbSeek(xFilial("SG1")+sg1->G1_COMP)
				MR225Expl(	G1_COD,;
							nQuantItem,;
							nNivel+1,;
							cOpcionais,;
							IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),;
							SB1->B1_REVATU)
			EndIf
			dbGoto(nReg)
		endif
	
	EndIf
	dbSkip()
EndDo
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  23/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,aArray)
local _descricao	:= ''

sb1->(dbseek(xfilial('SB1')+mv_par01))

_descricao	:= alltrim(sb1->b1_desc) + ' - ' + sb1->b1_um

li:= 80
SetRegua(len(aSimula))

//For I := Len(aSimula) To 1 Step -1
For I := 1 to Len(aSimula)
	
    Incregua()

    If li > 65
		cabec(titulo, cabec1, cabec2, nomeprog, tamanho)

		li := 07
		@ li++ , 00 PSAY REPLICATE("*",133)
		@ li++ , 00 PSAY "Codigo ....................: " + mv_par01 +  " Descricao.........: "+_descricao
		@ li++ , 00 PSAY "Quantidade a ser Produzida : " + Transfor(mv_par02,'@E 99999999.9999')
		li++
		@ li++ , 00 PSAY "Nivel da estrutura exibido : " + StrZero(mv_par03,2) + "                         Exibe apenas falta:"+ If(mv_par04 == 1," Sim"," Nao")
		@ li++ , 00 PSAY "Tipo Material............. : " + Iif(mv_par06 == 1,"Importado ",Iif(mv_par06 == 2,"Nacional  ","Ambos     ")) +  "                 Almoxarifado......: "+ mv_par05
		@ li++ , 00 PSAY replicate("*",133)
		@ li++ , 00 PSAY "NV  Componente       Descricao                          |UN|Tp|  Necessidade|   Disponivel|        Falta|     Previsao|Sld.a Classif"
		//                XX  123456789012345  12345678901234567890123456789012345|XX|XX|999999.999999|999999.999999|999999.999999|999999.999999|999999.999999
		//                          1         2         3         4         5         6         7         8         9        10        11        12        13                      
		//                01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		@li++  , 00 PSAY replicate("*",133)
		li++
    Endif
	
	if !empty(aSimula[I,3]) //.and. aSimula[I,6]#0
	    li++
	    @ li, 000 PSay aSimula[I,1]
	    @ li, 004 PSay aSimula[I,2]
	    @ li, 021 PSay aSimula[I,3]+"|"
	    @ li, 056 PSay aSimula[I,4]+"|"
	    @ li, 059 PSay aSimula[I,5]+"|"
	    @ li, 062 PSay TRANSFORM(aSimula[I,6] ,"@E 999999.999999")+"|"
	    @ li, 076 PSay TRANSFORM(aSimula[I,7] ,"@E 999999.999999")+"|"
	    @ li, 090 PSay TRANSFORM(aSimula[I,8] ,"@E 999999.999999")+"|"
	    @ li, 104 PSay TRANSFORM(aSimula[I,9] ,"@E 999999.999999")+"|"
	    @ li, 118 PSay TRANSFORM(aSimula[I,10],"@E 999999.999999")
	endif

Next

Roda(cbcont,cbtxt,tamanho)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function AjustaSX1()

Local cAlias := alias()
Local aPerg  := {}
Local nI
Local nPerg
//            1     2                      3                       4                        5         6   7   8  9  10   11   12          13          14  15  16  17   18          19  20  21  22   23       24  25  26  27   28           29  30  31  32  33  34  35  36  37        38

aadd(aPerg, {"01", "Produto            ?", "Produto  ?          ", "Produto  ?          ", "mv_pa1", "C", 15, 0, 0, "G", "", "mv_par01", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "SB1REV", ""})
aadd(aPerg, {"02", "Quant. p/Simulacao ?", "Quant. p/Simulacao ?", "Quant. p/Simulacao ?", "mv_pa2", "N", 12, 6, 0, "G", "", "mv_par02", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"03", "Ate Nivel          ?", "Ate Nivel          ?", "Ate Nivel          ?", "mv_pa3", "N",  2, 0, 0, "G", "", "mv_par03", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"04", "Exibe apenas falta ?", "Exibe apenas falta ?", "Exibe apenas falta ?", "mv_pa4", "N",  1, 0, 0, "C", "", "mv_par04", "Sim"      , "", "", "", "", "Nao"      , "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"05", "Almoxarifado       ?", "Almoxarifado       ?", "Almoxarifado       ?", "mv_pa5", "C",  2, 0, 0, "G", "", "mv_par05", "         ", "", "", "", "", "         ", "", "", "", "", "      ", "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})
aadd(aPerg, {"06", "Tipo de Materiais  ?", "Tipo de Materiais  ?", "Tipo de Materiais  ?", "mv_pa6", "N",  1, 0, 0, "C", "", "mv_par06", "Importado", "", "", "", "", "Nacional" , "", "", "", "", "Ambos" , "", "", "", "", "          ", "", "", "", "", "", "", "", "", "      ", ""})

nPerg := len(aPerg)

dbSelectArea("SX1")
dbSetOrder(1)
dbGotop()
for nI := 1 to nPerg
    dbSelectArea("SX1")
    dbSetOrder(1)
    dbGotop()
	if ! dbseek(cPerg + aPerg[nI][1])
		reclock("SX1", .T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := aPerg[nI][1]
		SX1->X1_PERGUNT := aPerg[nI][2]
		SX1->X1_PERSPA  := aPerg[nI][3]
		SX1->X1_PERENG  := aPerg[nI][4]
		SX1->X1_VARIAVL := aPerg[nI][5]
		SX1->X1_TIPO    := aPerg[nI][6]
		SX1->X1_TAMANHO := aPerg[nI][7]
		SX1->X1_DECIMAL := aPerg[nI][8]
		SX1->X1_PRESEL  := aPerg[nI][9]
		SX1->X1_GSC     := aPerg[nI][10]
		SX1->X1_VALID   := aPerg[nI][11]
		SX1->X1_VAR01   := aPerg[nI][12]
		SX1->X1_DEF01   := aPerg[nI][13]
		SX1->X1_DEFSPA1 := aPerg[nI][14]
		SX1->X1_DEFENG1 := aPerg[nI][15]
		SX1->X1_CNT01   := aPerg[nI][16]
		SX1->X1_VAR02   := aPerg[nI][17]
		SX1->X1_DEF02   := aPerg[nI][18]
		SX1->X1_DEFSPA2 := aPerg[nI][19]
		SX1->X1_DEFENG2 := aPerg[nI][20]
		SX1->X1_CNT02   := aPerg[nI][21]
		SX1->X1_VAR03   := aPerg[nI][22]
		SX1->X1_DEF03   := aPerg[nI][23]
		SX1->X1_DEFSPA3 := aPerg[nI][24]
		SX1->X1_DEFENG3 := aPerg[nI][25]
		SX1->X1_CNT03   := aPerg[nI][26]
		SX1->X1_VAR04   := aPerg[nI][27]
		SX1->X1_DEF04   := aPerg[nI][28]
		SX1->X1_DEFSPA4 := aPerg[nI][29]
		SX1->X1_DEFENG4 := aPerg[nI][30]
		SX1->X1_CNT04   := aPerg[nI][31]
		SX1->X1_VAR05   := aPerg[nI][32]
		SX1->X1_DEF05   := aPerg[nI][33]
		SX1->X1_DEFSPA5 := aPerg[nI][34]
		SX1->X1_DEFENG5 := aPerg[nI][35]
		SX1->X1_CNT05   := aPerg[nI][36]
		SX1->X1_F3      := aPerg[nI][37]
		SX1->X1_GRPSXG  := aPerg[nI][38]
		msunlock()
	endif
next nI

dbSelectArea(cAlias)

return




















//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// PRIMA


//-------------------------------------------------------------------
/*/{Protheus.doc} 
WorkProcess - Cria tabela temporaria para uso da interface principal
          
@param: Nil
@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Fun120CriaTemporarios()

Local aCampos := {}
Local aSG1CamposApoio := {}
Local cAlias  := ""
Local cAliasArq 					:= GetNextAlias()	    // Gera alias para a tabela temporรกria
Local aRetorno	:= {}

////////////////////////////////////////////////////////////
// Gera estrutura temporario para SG1																					//
////////////////////////////////////////////////////////////
aCampos 			:= {}		// SG1->( dbStruct() )
cAlias  			:= ""
Lk1Next 		:= 0
cAliasArq 	:= GetNextAlias()	    // Gera alias para a tabela temporaria

AADD(aSG1CamposApoio,  {"TOTALGERAL"  	,"C"																					,004																					,0				})	
AADD(aSG1CamposApoio,  {"TOTALNIVEL"  	,"C"																					,004																					,0				})	
AADD(aSG1CamposApoio,  {"SEQUENC"  				,"C"																					,008																					,0				})	
AADD(aSG1CamposApoio,  {"G1_FILIAL" 			,TAMSX3("G1_FILIAL")[3]		,TAMSX3("G1_FILIAL")[1]		,TAMSX3("G1_FILIAL")[2]				})	
AADD(aSG1CamposApoio,  {"STATUS" 						,"C"																					,001																					,000				})	
AADD(aSG1CamposApoio,  {"G1_PCOD" 	 			,TAMSX3("G1_COD")[3]					,TAMSX3("G1_COD")[1]					,TAMSX3("G1_COD")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_PDESC" 	   ,TAMSX3("B1_DESC")[3]				,TAMSX3("B1_DESC")[1]				,TAMSX3("B1_DESC")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_PQUANT" 			,TAMSX3("G1_QUANT")[3]			,TAMSX3("G1_QUANT")[1]			,TAMSX3("G1_QUANT")[2] 						})	


AADD(aSG1CamposApoio,  {"G1_COMP" 	 			,TAMSX3("G1_COMP")[3]				,TAMSX3("G1_COMP")[1]				,TAMSX3("G1_COMP")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_COMPALT" 	 ,TAMSX3("G1_COMP")[3]				,TAMSX3("G1_COMP")[1]				,TAMSX3("G1_COMP")[2] 							})		// Ira informar se utilizou componente alternativo
AADD(aSG1CamposApoio,  {"G1_DESC" 	 			,TAMSX3("B1_DESC")[3]				,TAMSX3("B1_DESC")[1]				,TAMSX3("B1_DESC")[2] 							})	
AADD(aSG1CamposApoio,  {"G1_TRT" 	 				,TAMSX3("G1_TRT")[3]					,TAMSX3("G1_TRT")[1]					,TAMSX3("G1_TRT")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_QUANT" 				,TAMSX3("G1_QUANT")[3]			,TAMSX3("G1_QUANT")[1]			,TAMSX3("G1_QUANT")[2] 						})	
AADD(aSG1CamposApoio,  {"G1_INI" 						,TAMSX3("G1_INI")[3]					,TAMSX3("G1_INI")[1]					,TAMSX3("G1_INI")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_FIM" 						,TAMSX3("G1_FIM")[3]					,TAMSX3("G1_FIM")[1]					,TAMSX3("G1_FIM")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_NIV" 						,TAMSX3("G1_NIV")[3]					,TAMSX3("G1_NIV")[1]					,TAMSX3("G1_NIV")[2] 								})	
AADD(aSG1CamposApoio,  {"G1_GROPC" 				,TAMSX3("G1_GROPC")[3]			,TAMSX3("G1_GROPC")[1]			,TAMSX3("G1_GROPC")[2] 						})	
AADD(aSG1CamposApoio,  {"G1_OPC" 						,TAMSX3("G1_OPC")[3]					,TAMSX3("G1_OPC")[1]					,TAMSX3("G1_OPC")[2] 								})	
AADD(aSG1CamposApoio,  {"B1_TIPO" 					,TAMSX3("B1_TIPO")[3]				,TAMSX3("B1_TIPO")[1]				,TAMSX3("B1_TIPO")[2] 							})	
AADD(aSG1CamposApoio,  {"B1_GRUPO" 				,TAMSX3("B1_GRUPO")[3]			,TAMSX3("B1_GRUPO")[1]			,TAMSX3("B1_GRUPO")[2] 						})	
AADD(aSG1CamposApoio,  {"B1_UM" 							,TAMSX3("B1_UM")[3]						,TAMSX3("B1_UM")[1]						,TAMSX3("B1_UM")[2] 									})	
AADD(aSG1CamposApoio,  {"B1_IMPORT"				,TAMSX3("B1_IMPORT")[3]		,TAMSX3("B1_IMPORT")[1]		,TAMSX3("B1_IMPORT")[2] 						})	


AADD(aSG1CamposApoio,  {"D4RECNO" 					,TAMSX3("D4_QTDEORI")[3]	,TAMSX3("D4_QTDEORI")[1]	,TAMSX3("D4_QTDEORI")[2] 				})	
AADD(aSG1CamposApoio,  {"D4OP" 								,TAMSX3("D4_OP")[3]						,TAMSX3("D4_OP")[1]						,TAMSX3("D4_OP")[2] 									})	
AADD(aSG1CamposApoio,  {"D4QUANT" 					,TAMSX3("D4_QTDEORI")[3]	,TAMSX3("D4_QTDEORI")[1]	,TAMSX3("D4_QTDEORI")[2] 				})	
AADD(aSG1CamposApoio,  {"D4TRT" 							,TAMSX3("D4_TRT")[3]					,TAMSX3("D4_TRT")[1]					,TAMSX3("D4_TRT")[2] 								})	
AADD(aSG1CamposApoio,  {"D4DELYN" 					,"C"																					,030																					,000 																								})	


AADD(aSG1CamposApoio,  {"B2_SLDDISP"			,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Campo Calculado = (Saldo Total Soma Armazens 21 e 75   - Empenho Total Soma Armazens 21 e 75 )
AADD(aSG1CamposApoio,  {"B2_SLDTOTA"			,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Saldo Total Soma Armazens 21 e 75
AADD(aSG1CamposApoio,  {"B2_EMPTOTA"			,TAMSX3("B2_QEMP")[3]				,TAMSX3("B2_QEMP")[1]				,TAMSX3("B2_QEMP")[2] 						})			// Empenho Total Soma Armazens 21 e 75

AADD(aSG1CamposApoio,  {"B2_SLD21"					,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Saldo Armazens 21
AADD(aSG1CamposApoio,  {"B2_EMP21"					,TAMSX3("B2_QEMP")[3]				,TAMSX3("B2_QEMP")[1]				,TAMSX3("B2_QEMP")[2] 						})			// Empenho Armazens 21

AADD(aSG1CamposApoio,  {"B2_SLD75"					,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Saldo Armazens 75
AADD(aSG1CamposApoio,  {"B2_EMP75"					,TAMSX3("B2_QEMP")[3]				,TAMSX3("B2_QEMP")[1]				,TAMSX3("B2_QEMP")[2] 						})			// Empenho Armazens 75

AADD(aSG1CamposApoio,  {"B2_SLDFAL"				,TAMSX3("B2_QATU")[3]				,TAMSX3("B2_QATU")[1]				,TAMSX3("B2_QATU")[2] 						})			// Componente Falta

AADD(aSG1CamposApoio,  {"B2_CM1"		     ,TAMSX3("B2_CM1")[3]	     ,TAMSX3("B2_CM1")[1]				,TAMSX3("B2_CM1")[2] 						})			// Custo Unitario do produto
AADD(aSG1CamposApoio,  {"B2_SALPEDI"			,TAMSX3("B2_SALPEDI")[3]	,TAMSX3("B2_SALPEDI")[1]				,TAMSX3("B2_SALPEDI")[2] 						})			// Qtde prevista p/ entrar
AADD(aSG1CamposApoio,  {"B2_NAOCLAS"			,TAMSX3("B2_NAOCLAS")[3]	,TAMSX3("B2_NAOCLAS")[1]				,TAMSX3("B2_NAOCLAS")[2] 						})			// Quantidade nao Enderecada


For Lk1Next := 1 To Len(aSG1CamposApoio)
				//             01-Nome do Campo             ,02-Tipo Campo                ,03-Tamanho campo    									,04-Decimais Campo
				AADD(aCampos, {aSG1CamposApoio[Lk1Next][01] ,aSG1CamposApoio[Lk1Next][02] ,aSG1CamposApoio[Lk1Next][03]	,aSG1CamposApoio[Lk1Next][04] })	
Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF
DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAliasSG1")
DBSelectArea("cAliasSG1")
cChave := "SEQUENC+G1_PCOD"
cAliasSG1->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))

Return Nil












/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun327PreparaStru() - Prepara carga da estrutura

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/

Static FUNCTION Fun327PreparaStru()

FOR I := 1 TO LEN(aSimula) 

				// Atualiza tabela de materiais necessarios	
				dbSelectArea("cAliasSG1")
    Reclock("cAliasSG1",.T.)
    cAliasSG1->G1_FILIAL      :=   xFilial("SG1")
    cAliasSG1->SEQUENC								:= 		""	  // aTMPESTR[I][1]	// cSeq
    cAliasSG1->G1_PCOD		      :=   mv_par01		// Codigo Pai do Componente
				cAliasSG1->G1_PDESC     		:=   Posicione("SB1",1,xFilial("SB1") + mv_par01, "B1_DESC")   // Descri็ใo Produto PAI
    cAliasSG1->G1_PQUANT      :=   mv_par02		// 	Pai Quantidade

    cAliasSG1->G1_COMP		      :=   aSimula[I,2]										// cAliasSG1->G1_COMP
    cAliasSG1->G1_DESC		      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_DESC")   // Descri็ใo Produto Componente
    cAliasSG1->G1_QUANT      	:=   aSimula[I,6]
    cAliasSG1->G1_NIV 	      	:=   aSimula[I,1]
				cAliasSG1->B1_TIPO			     :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_TIPO") 
    cAliasSG1->B1_GRUPO	      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_GRUPO") 
				cAliasSG1->B1_UM				      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_UM") 

				cAliasSG1->B2_SLDTOTA 			:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_QATU") +  Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_QATU")       //  Saldo Total Soma Armazens 21 e 75
				cAliasSG1->B2_EMPTOTA 			:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_QEMP") +  Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_QEMP")       //  Empenho Total Soma Armazens 21 e 75
				cAliasSG1->B2_SLD21 					:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_QATU")       // Saldo Armazens 21
				cAliasSG1->B2_EMP21 					:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_QEMP")       // Empenho Armazens 21
				cAliasSG1->B2_SLD75 					:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_QATU")       // Saldo Armazens 75
				cAliasSG1->B2_EMP75 					:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_QEMP")        // Empenho Armazens 75

				cAliasSG1->B1_IMPORT				      :=   Posicione("SB1",1,xFilial("SB1") + aSimula[I,2], "B1_IMPORT") 

				Do CASE
				Case Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_CM1") <> 0
									cAliasSG1->B2_CM1		    		:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_CM1")		// Custo Unitario do produto
				Case Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_CM1") <> 0
									cAliasSG1->B2_CM1		    		:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_CM1")		// Custo Unitario do produto
				EndCase

				cAliasSG1->B2_SALPEDI				:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_SALPEDI") +  Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_SALPEDI") 		// Qtde prevista p/ entrar
				cAliasSG1->B2_NAOCLAS				:=    Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "21" , "B2_NAOCLAS") +  Posicione("SB2",1,xFilial("SB2") + aSimula[I,2] + "75" , "B2_NAOCLAS")			// Quantidade nao Enderecada
    MsUnlock()												               


				// Calcula o Saldo Disponivel
    Reclock("cAliasSG1",.F.)
				cAliasSG1->B2_SLDDISP			:= cAliasSG1->B2_SLDTOTA - cAliasSG1->B2_EMPTOTA
				MsUnlock()												               

				// Calcula a falta
				Do Case
				Case cAliasSG1->B2_SLDDISP = 0			// Nใo Tem Saldo Disponivel
									Reclock("cAliasSG1",.F.)
									cAliasSG1->B2_SLDFAL 				:=    cAliasSG1->G1_QUANT
    					MsUnlock()												               

				Case cAliasSG1->B2_SLDDISP < 0			// Saldo Disponivel NEGATIVO
									Reclock("cAliasSG1",.F.)
									cAliasSG1->B2_SLDFAL 				:=    cAliasSG1->G1_QUANT
    					MsUnlock()												               

				Case cAliasSG1->B2_SLDDISP = cAliasSG1->G1_QUANT
									Reclock("cAliasSG1",.F.)
									cAliasSG1->B2_SLDFAL 				:=    0
    					MsUnlock()				


				Case cAliasSG1->B2_SLDDISP > cAliasSG1->G1_QUANT
									Reclock("cAliasSG1",.F.)
									cAliasSG1->B2_SLDFAL 				:=    0
    					MsUnlock()				

				Case cAliasSG1->B2_SLDDISP < cAliasSG1->G1_QUANT
									Reclock("cAliasSG1",.F.)
									cAliasSG1->B2_SLDFAL 				:=    cAliasSG1->G1_QUANT - cAliasSG1->B2_SLDDISP
    					MsUnlock()				

				Endcase

Next I
Return()



// pensa

// Nete, vvapval@terra.com.br, roco.vape@terra.com.br, leoniomelo@hotmail.com, eu


/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun587ExibeResultado(). Exibe resultado da compara็ใo

@param: Nil
@author: Prima - Paulo Melo
@since: 10/10/2016
@version:  1.1
@Uso: NIO8A01
------------------------------------------------------------------------------------------ **/

Static Function Fun587ExibeResultado()

Local nCont 						:= 0
Local aCampos					:= {}
Private oBrowse
Private cAliasSG1
Private cAliasSB2
Private aCols																									:= {}
Private aAmb010OnLineDicionarioApoio		:= {}
Private aRotina																							:= BMenuDef()

dbSelectArea("cAliasSG1")
dbGotop()
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("cAliasSG1")	
oBrowse:SetDescription("Prima Nitere - Analise de Capacidade de Atendimento. V11")
oBrowse:SetWalkthru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetLocate()
oBrowse:DisableDetails()
oBrowse:DisableConfig()



//oBrowse:AddColumn({STR0025, 50, "BUDGET", "N", 17, 2, "@E 999,999,999,999,999.99", "RIGHT", .F., .F.})
//																																																																																																																																																																																							,0=Centralizado																																																																																																								,Code-Block de valida็ใo																																									,Vari?vel a ser					,Code-Block								,coluna sera
//																																																																																																																																																																																							,1=Esquerda																																																																																																												,Coluna																		,														,Code-Block de execu็ใo		,utilizada										,execu็ใo										,exibida nos				
// 																				Titulo da coluna																											,Code-Block de carga dos dados																,Tipo de dados																													,Picture																										,2=Direita						,Tamanho																																			, Decimal																																		,Permite Editar		,apos edi็ใo													,exibe imagem		,duplo clique												,edi็ใo (ReadVar)			,clique no header		,detalhes do Browse						,Op็๕es de carga dos dados (Ex: 1=Sim, 2=n?o)																																																						


// oBrowse:AddColumn({"ESTR-Contador Geral"														, 	&("{|| cAliasSG1->" + "TOTALGERAL" + "}")												,"C" 	 																										,"@!"																												,1														,004																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
// oBrowse:AddColumn({"ESTR-Contador Nivel"														, 	&("{|| cAliasSG1->" + "TOTALNIVEL" + "}")												,"C" 	 																										,"@!"																												,1														,004																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
//oBrowse:AddColumn({"ESTR-Sequencia"																			, 	&("{|| cAliasSG1->" + "SEQUENC" + "}")															,"C" 	 																										,"@!"																												,1														,004																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
//oBrowse:AddColumn({"ESTR-TRT"																									, 	&("{|| cAliasSG1->" + "G1_TRT" + "}")																,TAMSX3("G1_TRT")[3] 	 										,PesqPict("SG1","G1_TRT") 							,1														,TAMSX3("G1_TRT")[1]								,TAMSX3("G1_TRT")[2]									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"Principal Codigo"																													, 	&("{|| cAliasSG1->" + "G1_PCOD" + "}")					,TAMSX3("G1_COD")[3] 	 										,PesqPict("SG1","G1_COD") 							,1														,TAMSX3("G1_COD")[1]								,TAMSX3("G1_COD")[2]									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Principal Descri็ใo"																										, 	&("{|| cAliasSG1->" + "G1_PDESC" + "}")				,TAMSX3("B1_DESC")[3] 	 									,PesqPict("SB1","B1_DESC") 						,1														,TAMSX3("B1_DESC")[1]							,TAMSX3("B1_DESC")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Principal-Quantidade"																									, 	&("{|| cAliasSG1->" + "G1_PQUANT" + "}")			,TAMSX3("G1_QUANT")[3] 	 								,PesqPict("SG1","G1_QUANT") 					,2														,TAMSX3("G1_QUANT")[1]						,TAMSX3("G1_QUANT")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"Componente Codigo"																												, 	&("{|| cAliasSG1->" + "G1_COMP" + "}")					,TAMSX3("G1_COMP")[3] 	 									,PesqPict("SG1","G1_COMP") 						,1														,TAMSX3("G1_COMP")[1]							,TAMSX3("G1_COMP")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Componente Descri็ใo"																									, 	&("{|| cAliasSG1->" + "G1_DESC" + "}")					,TAMSX3("G1_DESC")[3] 	 									,PesqPict("SB1","B1_DESC") 						,1														,TAMSX3("B1_DESC")[1]							,TAMSX3("B1_DESC")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"UM"																																											, 	&("{|| cAliasSG1->" + "B1_UM" + "}")							,TAMSX3("B1_UM")[3] 	 											,PesqPict("SB1","B1_UM") 								,1														,TAMSX3("B1_UM")[1]									,TAMSX3("B1_UM")[2]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Tipo"																																									, 	&("{|| cAliasSG1->" + "B1_TIPO" + "}")					,TAMSX3("B1_TIPO")[3] 	 									,PesqPict("SB1","B1_TIPO") 						,1														,TAMSX3("B1_TIPO")[1]							,TAMSX3("B1_TIPO")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Grupo"																																								, 	&("{|| cAliasSG1->" + "B1_GRUPO" + "}")				,TAMSX3("B1_GRUPO")[3] 	 								,PesqPict("SB1","B1_GRUPO") 					,1														,TAMSX3("B1_GRUPO")[1]						,TAMSX3("B1_GRUPO")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Produto Importado"																												, 	&("{|| cAliasSG1->" + "B1_IMPORT" + "}")			,TAMSX3("B1_IMPORT")[3] 	 							,PesqPict("SB1","B1_IMPORT") 				,1														,TAMSX3("B1_IMPORT")[1]					,TAMSX3("B1_IMPORT")[2]						,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"Componente Necessidade"																							, 	&("{|| cAliasSG1->" + "G1_QUANT" + "}")				,TAMSX3("G1_QUANT")[3] 	 								,PesqPict("SG1","G1_QUANT") 					,2														,TAMSX3("G1_QUANT")[1]						,TAMSX3("G1_QUANT")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Saldo disponํvel menos empenhos"														, 	&("{|| cAliasSG1->" + "B2_SLDDISP" + "}")		,TAMSX3("B2_QATU")[3] 	 									,PesqPict("SB2","B2_QATU") 					,2															,TAMSX3("B2_QATU")[1]							,TAMSX3("B2_QATU")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Componente Falta"      																							, 	&("{|| cAliasSG1->" + "B2_SLDFAL" + "}")	 	,TAMSX3("G1_QUANT")[3] 	 								,PesqPict("SG1","G1_QUANT") 					,2														,TAMSX3("G1_QUANT")[1]						,TAMSX3("G1_QUANT")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"Arm. Total Geral Saldo"																	   			, 	&("{|| cAliasSG1->" + "B2_SLDTOTA" + "}")		,TAMSX3("B2_QATU")[3] 	 									,PesqPict("SB2","B2_QATU") 						,2														,TAMSX3("B2_QATU")[1]								,TAMSX3("B2_QATU")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Arm. Total	Geral Empenho"																		   , 	&("{|| cAliasSG1->" + "B2_EMPTOTA" + "}")		,TAMSX3("B2_QEMP")[3] 	 									,PesqPict("SB2","B2_QEMP") 						,2														,TAMSX3("B2_QEMP")[1]								,TAMSX3("B2_QEMP")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"Arm. 21 Total Saldo"																										, 	&("{|| cAliasSG1->" + "B2_SLD21" + "}")		  ,TAMSX3("B2_QATU")[3] 	 									,PesqPict("SB2","B2_QATU") 						,2														,TAMSX3("B2_QATU")[1]								,TAMSX3("B2_QATU")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Arm. 21 Total	Empenho"																								, 	&("{|| cAliasSG1->" + "B2_EMP21" + "}")		  ,TAMSX3("B2_QEMP")[3] 	 									,PesqPict("SB2","B2_QEMP") 						,2														,TAMSX3("B2_QEMP")[1]								,TAMSX3("B2_QEMP")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"Arm. 75 Total Saldo"																										, 	&("{|| cAliasSG1->" + "B2_SLD75" + "}")		  ,TAMSX3("B2_QATU")[3] 	 									,PesqPict("SB2","B2_QATU") 						,2														,TAMSX3("B2_QATU")[1]								,TAMSX3("B2_QATU")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Arm. 75 Total	Empenho"																								, 	&("{|| cAliasSG1->" + "B2_EMP75" + "}")		  ,TAMSX3("B2_QEMP")[3] 	 									,PesqPict("SB2","B2_QEMP") 						,2														,TAMSX3("B2_QEMP")[1]								,TAMSX3("B2_QEMP")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:AddColumn({"Custo Unitario"																															, 	&("{|| cAliasSG1->" + "B2_CM1" + "}")		  ,TAMSX3("B2_CM1")[3] 	 												,PesqPict("SB2","B2_CM1") 						,2														 ,TAMSX3("B2_CM1")[1]									,TAMSX3("B2_CM1")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Quantidade prevista p/ entrar"																, 	&("{|| cAliasSG1->" + "B2_SALPEDI" + "}")		  ,TAMSX3("B2_SALPEDI")[3] 	 				,PesqPict("SB2","B2_SALPEDI") 						,2											,TAMSX3("B2_SALPEDI")[1]					,TAMSX3("B2_SALPEDI")[2]				,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
oBrowse:AddColumn({"Quantidade nao Enderecada"																				, 	&("{|| cAliasSG1->" + "B2_NAOCLAS" + "}")		  ,TAMSX3("B2_NAOCLAS")[3] 	 				,PesqPict("SB2","B2_NAOCLAS") 						,2											,TAMSX3("B2_NAOCLAS")[1]					,TAMSX3("B2_NAOCLAS")[2]				,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								


//oBrowse:AddColumn({"ESTR-USOU COMPONENTE ALTERNATIVO"	, 	&("{|| cAliasSG1->" + "G1_COMPALT" + "}")												,TAMSX3("G1_COMP")[3] 	 									,PesqPict("SG1","G1_COMP") 						,1														,TAMSX3("G1_COMP")[1]							,TAMSX3("G1_COMP")[2]								,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )	
//oBrowse:AddColumn({"EMP-Ordem Produ็ใo"															, 	&("{|| cAliasSG1->" + "D4OP" + "}")																		,TAMSX3("D4_OP")[3] 	 											,PesqPict("SD4","D4_OP") 								,1														,TAMSX3("D4_OP")[1]									,TAMSX3("D4_OP")[2]										,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
//oBrowse:AddColumn({"EMP-Quantidade"																			, 	&("{|| cAliasSG1->" + "D4QUANT" + "}")															,TAMSX3("D4_QUANT")[3] 	 								,PesqPict("SD4","D4_QUANT") 					,2														,TAMSX3("D4_QUANT")[1]						,TAMSX3("D4_QUANT")[2]							,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
//oBrowse:AddColumn({"EMP-TRT"																										, 	&("{|| cAliasSG1->" + "D4TRT" + "}")																	,TAMSX3("D4_TRT")[3] 	 										,PesqPict("SD4","D4_TRT") 							,1														,TAMSX3("D4_TRT")[1]								,TAMSX3("D4_TRT")[2]									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								
//oBrowse:AddColumn({"EMP-STATUS"																							, 	&("{|| cAliasSG1->" + "D4DELYN" + "}")															,"C" 	 																										,"@!" 																											,1														,030																								,000																									,.T.													,	{||.T.}																,.F. 										,	{||.T.}																,NIL																,{||.T.}											,.F.																					,.T.,{} } )																																																								

oBrowse:Activate()

dbSelectArea("cAliasSG1")
cAliasSG1->(DbCloseArea())





dbSelectArea("SB1")
Return







//------------------------------------------------------------------------------------------
/* {Protheus.doc} MenuDef

@author    Prima projetos para Nitere
@version   1.1
@since     13/10/2016
*/
//------------------------------------------------------------------------------------------

Static Function BMenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE ""	 ACTION 'PesqBrw'									OPERATION 1 ACCESS 0	//'Pesquisar'
Return aRotina

