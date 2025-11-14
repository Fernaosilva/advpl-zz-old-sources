#INCLUDE "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณACAR615   ณ Autor ณBruno Paulinelli       ณ Data ณ03/07/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLocacao   ณ Fabr.Tradicional ณContato ณbruno.paulinelli@microsiga.com.brฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณRelat๓rio de turmas com vagas estouradas                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAplicacao ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณMP8                                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista Resp.ณ  Data  ณ Bops ณ Manutencao Efetuada                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ  /  /  ณ      ณ                                        ณฑฑ
ฑฑณ              ณ  /  /  ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAR615()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cPerg			:= "ACR615"
Local cDesc1        := "Este programa tem como objetivo imprimir o relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Relat๓rio de turmas com vagas estouradas"
Local cPict         := ""
Local titulo       	:= "Relat๓rio de turmas com vagas estouradas"
Local Cabec1		:= " "
Local Cabec2		:= " "
Local imprime      	:= .T.

Private nLin       	:= 80
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 132
Private tamanho     := "M"
Private nomeprog    := "ACAR615 " // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn		:= { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}

Private nLastKey    := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "ACAR615 " // Coloque aqui o nome do arquivo usado para impressao em disco
Private _aAreaTMP
Private _cNumPre
Private _nDif
Private cString 	:= "JBO"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


// Validando Grupo de Perguntas
ValidPerg( cPerg )

PERGUNTE(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,Tamanho,,.F.)


If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Bruno Paulinelli   บ Data ณ  03/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local cUnidade
Local nTotUni  := 0 
Local nTotGeral:= 0         
Local cQry			:= " "

cQry :=" SELECT JAH_UNIDAD, JA3_DESLOC, JBO_CODCUR, " 	
cQry +=" 	X5_DESCRI, JBO_PERLET, JAH_DESC, " 	
cQry +=" 	JBO_HABILI,	JDK_DESC, JBO_LIVRE, JBO_TURMA "  
cQry +=" FROM "+RetSqlName("JBO")+" JBO "      
cQry +=" INNER JOIN "+RetSqlName("JAR")+" JAR "
cQry +=" 	ON JAR_FILIAL = '"+xFilial("JAR")+"' "
cQry +="   	AND JBO_CODCUR = JAR_CODCUR " 
cQry +=" 	AND JBO_PERLET = JAR_PERLET "
cQry +=" INNER JOIN "+RetSqlName("JAH")+" JAH "
cQry +=" 	ON JAH_FILIAL = '"+xFilial("JAH")+"' "
cQry +="   	AND JBO_CODCUR = JAH_CODIGO " 
cQry +=" INNER JOIN "+RetSqlName("JAF")+" JAF "
cQry +=" 	ON JAF_FILIAL = '"+xFilial("JAF")+"' "
cQry +="   	AND JAH_CURSO = JAF_COD "
cQry +="   	AND JAH_VERSAO = JAF_VERSAO " 
cQry +=" INNER JOIN "+RetSqlName("JA3")+" JA3 "
cQry +=" 	ON JA3_FILIAL = '"+xFilial("JA3")+"' "
cQry +="   	AND JAH_UNIDAD = JA3_CODLOC " 
cQry +=" INNER JOIN "+RetSqlName("SX5")+" SX5 "
cQry +=" 	ON X5_FILIAL = '"+xFilial("SX5")+"' "
cQry +="   	AND JAH_TURNO = X5_CHAVE "
cQry +="   	AND X5_TABELA = 'F5' " 
cQry +=" LEFT JOIN "+RetSqlName("JDK")+" JDK "
cQry +=" 	ON JDK_FILIAL = '"+xFilial("JDK")+"' "
cQry +="   	AND JBO.JBO_HABILI = JDK.JDK_CODIGO "
cQry +="   	AND JDK.D_E_L_E_T_ = ' ' " 
cQry +=" WHERE  JBO_FILIAL = '"+xFilial("JBO")+"' " 
cQry +=" 	AND JAR.D_E_L_E_T_ = ' ' "
cQry +="   	AND JBO.D_E_L_E_T_ = ' ' "
cQry +="   	AND JAF.D_E_L_E_T_ = ' ' "
cQry +="    AND JAH.D_E_L_E_T_ = ' ' "
cQry +="    AND JA3.D_E_L_E_T_ = ' ' "
cQry +="    AND SX5.D_E_L_E_T_ = ' ' "
cQry +="    AND JBO_LIVRE < 0 "
cQry +=" 	AND (JAR_ANOLET BETWEEN " + "'" + mv_par01 + "'" + " AND " + "'" + mv_par02 + "'" + " ) "
cQry +=" 	AND (JAR_PERIOD BETWEEN " + "'" + mv_par03 + "'" + " AND " + "'" + mv_par04 + "'" + " ) "
cQry +=" 	AND (JAF_AREA   BETWEEN " + "'" + mv_par05 + "'" + " AND " + "'" + mv_par06 + "'" + " ) "
cQry +=" 	AND (JAH_CURSO  BETWEEN " + "'" + mv_par07 + "'" + " AND " + "'" + mv_par08 + "'" + " ) "
cQry +=" 	AND (JAH_UNIDAD BETWEEN " + "'" + mv_par09 + "'" + " AND " + "'" + mv_par10 + "'" + " ) "
cQry +=" 	AND (JAH_TURNO  BETWEEN " + "'" + mv_par11 + "'" + " AND " + "'" + mv_par12 + "'" + " ) "
cQry +=" 	AND (JBO_PERLET BETWEEN " + "'" + mv_par13 + "'" + " AND " + "'" + mv_par14 + "'" + " ) "
cQry +=" 	AND (JBO_HABILI BETWEEN " + "'" + mv_par15 + "'" + " AND " + "'" + mv_par16 + "'" + " ) " 
cQry +=" 	AND (JBO_TURMA  BETWEEN " + "'" + mv_par17 + "'" + " AND " + "'" + mv_par18 + "'" + " ) " 
cQry +=" ORDER BY JAH_UNIDAD, JAH_CURSO, JBO_PERLET, JBO_HABILI, JBO_TURMA " 
cQry := ChangeQuery( cQry )
//Criacao do arquivo temporario para exebicao de resultados da Query
SQL->(DbCloseArea())
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)

//Forma regua de load de acordo com a quantidade de registros no Arquivo temporario
SetRegua(RecCount())
SQL->(dbGoTop())

/*
|------------------------------------------|
|Logica que dara estrutura para o relatorio|
|------------------------------------------|
*/

While SQL->(!EOF())
	
	nlin:=nlin+2
	
	// Imprime Cabecalho
	If nLin > 65
		nLin:= Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	    nLin++
	EndIf

	@nLin,000 PSAY "Unidade: " + SQL->JAH_UNIDAD + '-' + SQL->JA3_DESLOC
 	nlin++
	
	@nLin,000 PSAY Replicate("-",limite)
	nLin++
                
	@nLin,000 PSAY "C. Vig. Descri็ใo                                 Turno           P.Letivo Habilita็ใo              Turma Vagas"
	nLin++
		
	//Variaveis "ponteiros", apontando para o primeiro registro do arquivo temporario
	cUnidade := SQL->JAH_UNIDAD

	While SQL->(!EOF()) .and. 	cUnidade == SQL->JAH_UNIDAD
		
		// Imprime Cabecalho
		If nLin > 65
			nLin:= Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin:= nLin + 2
		EndIf

		@nLin,000 PSAY SQL->JBO_CODCUR
		@nLin,008 PSAY SubStr(SQL->JAH_DESC,1,40)
		@nLin,050 PSAY SubStr(SQL->X5_DESCRI,1,15)
		@nLin,066 PSAY SQL->JBO_PERLET
		@nLin,075 PSAY SQL->JBO_HABILI + '-' + SubStr(SQL->JDK_DESC,1,20) 
		@nLin,102 PSAY SQL->JBO_TURMA
		@nLin,108 PSAY SQL->JBO_LIVRE
		
		nLin++             
	
		nTotUni   ++            
		nTotGeral ++
				
		SQL->(DbSkip()) //registro mudou, mas nossos ponteiros mantem o registro anterior		
	
		
	EndDo 
		
 	@nLin,000 PSAY Replicate("_",limite)
	nLin++            
	
	@nLin,001 PSAY "Total da Unidade "+cUnidade+": " + LTrim(Transform(nTotUni,"@E 999,999,999"))+" pend๊ncias"
    nLin++
    
    nTotUni := 0
		
	IncRegua()
	
EndDo

@nLin,001 PSAY "Total Geral            : " + LTrim(Transform(nTotGeral,"@E 999,999,999"))+" pend๊ncias"
nLin++ 

SQL->(DbCloseArea())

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

Return()



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณValidPerg บ Autor ณBruno Paulinelli    บ Data ณ  03/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao que monta automaticamente as perguntas do SX1		  บฑฑ
ฑฑบ          ณ     										                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Mixer                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ValidPerg( cPerg )
Local aAreaAnt := GetArea()
Local aAreaSX1 := SX1->(GetArea()) 
Local aPerg    := {}

aAdd( aPerg, {'01','Ano de ?' 		    , 'Ano de ?' 			, 'Ano de ?' 	          , 'mv_ch1', 'C', 4, 0, 0,'G', '','mv_par01','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'02','Ano ate ?'		    , 'Ano ate ?'			, 'Ano ate ?'	          , 'mv_ch2', 'C', 4, 0, 0,'G', '','mv_par02','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'03','Periodo do Ano de ?', 'Periodo do Ano de ?'	, 'Periodo do Ano de ?'   , 'mv_ch3', 'C', 2, 0, 0,'G', '','mv_par03','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'04','Periodo do Ano ate ?', 'Periodo do Ano ate ?', 'Periodo do Ano ate ?', 'mv_ch4', 'C', 2, 0, 0,'G', '','mv_par04','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'05','Area de ?'		     , 'Area de ?'			, 'Area de ?'  	          , 'mv_ch5', 'C', 6, 0, 0,'G', '','mv_par05','','','','','','','','','','','','','','JAG','S',''})
aAdd( aPerg, {'06','Area ate ?'          , 'Area ate ?'    	    , 'Area ate ?'	          , 'mv_ch6', 'C', 6, 0, 0,'G', '','mv_par06','','','','','','','','','','','','','','JAG','S',''})
aAdd( aPerg, {'07','Curso de ?'	         , 'Curso de ?'	    	, 'Curso de ?'	          , 'mv_ch7', 'C', 6, 0, 0,'G', '','mv_par07','','','','','','','','','','','','','','JAH','S',''})
aAdd( aPerg, {'08','Curso ate ?'        , 'Curso ate ?'    	    , 'Curso ate ?'	          , 'mv_ch8', 'C', 6, 0, 0,'G', '','mv_par08','','','','','','','','','','','','','','JAH','S',''})
aAdd( aPerg, {'09','Unidade de ?'	     , 'Unidade de ?'		, 'Unidade de ?'	      , 'mv_ch9', 'C', 6, 0, 0,'G', '','mv_par09','','','','','','','','','','','','','','JA3','S',''})
aAdd( aPerg, {'10','Unidade ate ?'	     , 'Unidade ate ?'		, 'Unidade ate ?'	      , 'mv_chA', 'C', 6, 0, 0,'G', '','mv_par10','','','','','','','','','','','','','','JA3','S',''})
aAdd( aPerg, {'11','Turno de ?'	         , 'Turno de ?'    	     , 'Turno de ?'	          , 'mv_chB', 'C', 3, 0, 0,'G', '','mv_par11','','','','','','','','','','','','','','F5','S',''})
aAdd( aPerg, {'12','Turno ate ?'	     , 'Turno ate ?'	     , 'Turno ate ?'	      , 'mv_chC', 'C', 3, 0, 0,'G', '','mv_par12','','','','','','','','','','','','','','F5','S',''})
aAdd( aPerg, {'13','Periodo Letivo de ?' , 'Periodo Letivo de ?' , 'Periodo Letivo de ?' , 'mv_chD', 'C', 2, 0, 0,'G', '','mv_par13','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'14','Periodo Letivo ate ?', 'Periodo Letivo ate ?', 'Periodo Letivo ate ?', 'mv_chE', 'C', 2, 0, 0,'G', '','mv_par14','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'15','Habilitacao de ?'    , 'Habilitacao de ?'	 , 'Habilitacao de ?'    , 'mv_chF', 'C', 6, 0, 0,'G', '','mv_par15','','','','','','','','','','','','','','JDK','S',''})
aAdd( aPerg, {'16','Habilitacao ate ?'   , 'Habilitacao ate ?'	 , 'Habilitacao ate ?'   , 'mv_chG', 'C', 6, 0, 0,'G', '','mv_par16','','','','','','','','','','','','','','JDK','S',''})
aAdd( aPerg, {'17','Turma de ?'          , 'Turma de ?'	         , 'Turma de ?'          , 'mv_chH', 'C', 3, 0, 0,'G', '','mv_par17','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'18','Turma ate ?'         , 'Turma ate ?'	     , 'Turma ate ?'         , 'mv_chI', 'C', 3, 0, 0,'G', '','mv_par18','','','','','','','','','','','','','','','S',''})


AjustaSX1( cPerg, aPerg )

RestArea(aAreaSX1)
RestArea(aAreaAnt)

Return NIL



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณAjustaSX1 บ Autor ณBruno Paulinelli    บ Data ณ  03/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao que ajusta o alias do Sx1                     	  บฑฑ
ฑฑบ          ณ     										                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - Mixer                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function AjustaSX1( cPerg, aPerg )

Local aArea     := GetArea()
Local aAreaSx1  := SX1->( GetArea() )
Local nX        := 0
Local nY        := 0
Local aCpoPerg  := {}

aAdd( aCpoPerg, 'X1_ORDEM'   ) // 01
aAdd( aCpoPerg, 'X1_PERGUNT' ) // 02
aAdd( aCpoPerg, 'X1_PERSPA'  ) // 03
aAdd( aCpoPerg, 'X1_PERENG'  ) // 04
aAdd( aCpoPerg, 'X1_VARIAVL' ) // 05
aAdd( aCpoPerg, 'X1_TIPO'    ) // 06
aAdd( aCpoPerg, 'X1_TAMANHO' ) // 07
aAdd( aCpoPerg, 'X1_DECIMAL' ) // 08
aAdd( aCpoPerg, 'X1_PRESEL'  ) // 09
aAdd( aCpoPerg, 'X1_GSC'     ) // 10
aAdd( aCpoPerg, 'X1_VALID'   ) // 11
aAdd( aCpoPerg, 'X1_VAR01'   ) // 12
aAdd( aCpoPerg, 'X1_DEF01'   ) // 13
aAdd( aCpoPerg, 'X1_DEFSPA1' ) // 14
aAdd( aCpoPerg, 'X1_DEFENG1' ) // 15
aAdd( aCpoPerg, 'X1_CNT01'   ) // 16
aAdd( aCpoPerg, 'X1_DEF02'   ) // 17
aAdd( aCpoPerg, 'X1_DEFSPA2' ) // 18
aAdd( aCpoPerg, 'X1_DEFENG2' ) // 19
aAdd( aCpoPerg, 'X1_DEF03'   ) // 20
aAdd( aCpoPerg, 'X1_DEFSPA3' ) // 21
aAdd( aCpoPerg, 'X1_DEFENG3' ) // 22
aAdd( aCpoPerg, 'X1_DEF04'   ) // 23
aAdd( aCpoPerg, 'X1_DEFSPA4' ) // 24
aAdd( aCpoPerg, 'X1_DEFENG4' ) // 25
aAdd( aCpoPerg, 'X1_F3'      ) // 26
aAdd( aCpoPerg, 'X1_PYME'    ) // 27
aAdd( aCpoPerg, 'X1_GRPSXG'  ) // 28
aAdd( aCpoPerg, 'X1_HELP'    ) // 29
aAdd( aCpoPerg, 'X1_PICTURE' ) // 30

dbSelectArea( "SX1" )
dbSetOrder( 1 )
For nX := 1 To Len( aPerg )
	If !dbSeek( cPerg + aPerg[nX][1] )
		RecLock( "SX1", .T. )
	Else	
		RecLock( "SX1", .F. )
	Endif	
	For nY := 1 To Len( aPerg[nX] )
		If aPerg[nX][nY] <> NIL .and. !Empty( aPerg[nX][nY] )
			SX1->( &( aCpoPerg[nY] ) ) := aPerg[nX][nY]
		EndIf
	Next
	SX1->X1_GRUPO := cPerg
	MsUnlock()
Next

RestArea( aAreaSX1 )
RestArea( aArea )
Return NIL
