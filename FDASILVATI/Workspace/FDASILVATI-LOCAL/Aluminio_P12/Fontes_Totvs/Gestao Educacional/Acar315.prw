#INCLUDE "ACAR315.ch"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR315   บ Autor ณ THIAGO DOS REIS    บ Data ณ  21/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ RELACAO DE DIPLOMAS ENTREGUES E NAO ENTREGUES              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MODULO GESTAO EDUCACIONAL                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR315()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"RELACAO DE DIPLOMAS ENTREGUES E NAO ENTREGUES"
Local cPict          := ""
Local titulo         := STR0003 //"RELACAO DE DIPLOMAS ENTREGUES E NAO ENTREGUES"
Local nLin           := 80
Local Cabec1         := ""
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd 			 := {} 

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "M"
Private nomeprog     := "ACAR315" // nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "ACA315"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ACAR315" // nome do arquivo usado para impressao em disco

Private cString := "JDU"

//inclusao do parametros na sx1
PutSx1(cPerg,"01",STR0004 ," "," ","mv_ch1","C",04,0,0,"G",""                                   ,""   ,,,"mv_par01") //"Ano de Registro de:"
PutSx1(cPerg,"02",STR0005," "," ","mv_ch2","C",04,0,0,"G","'Z' $ MV_PAR02 .OR. NAOVAZIO()"     ,""   ,,,"mv_par02") //"Ano de Registro ate:"
PutSx1(cPerg,"03",STR0006         ," "," ","mv_ch3","C",06,0,0,"G","Vazio().Or. ExistCpo('JA3')"        ,"JA3",,,"mv_par03") //"Unidade de:"
PutSx1(cPerg,"04",STR0007        ," "," ","mv_ch4","C",06,0,0,"G","'Z' $ MV_PAR04 .OR. ExistCpo('JA3')","JA3",,,"mv_par04") //"Unidade ate:"
PutSx1(cPerg,"05",STR0008    ," "," ","mv_ch5","C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"       ,"JAF",,,"mv_par05") //"Curso Padrao de:"
PutSx1(cPerg,"06",STR0009   ," "," ","mv_ch6","C",06,0,0,"G","'Z' $ MV_PAR06 .OR. ExistCpo('JAF')","JAF",,,"mv_par06") //"Curso Padrao ate:"
PutSx1(cPerg,"07",STR0010                ," "," ","mv_ch7","C",01,0,0,"C","naovazio"                           ,""   ,,,"mv_par07",STR0011,STR0011,STR0011,"",STR0012,STR0012,STR0012) //"Tipo"###"Entregue"###"Entregue"###"Entregue"###"Nao Entregue"###"Nao Entregue"###"Nao Entregue"

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Thiago dos Reis    บ Data ณ  21/06/05   บฑฑ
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
Local cQuebra   := ""
Local cQuery    := ""  
Local aTotAno   := {}
Local aTotLocal := {}
Local aTotCurso := {}
Local nI        := 0
Local cCurso    := ""
Local cAno      := ""
Local cLocal    := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01 - Ano de Registro de  ?                             ณ
//ณ mv_par02 - Ano de Registro ate ?                             ณ
//ณ mv_par03 - Unidade de          ?                             ณ
//ณ mv_par04 - Unidade ate         ?                             ณ
//ณ mv_par05 - Curso Padrao de     ?                             ณ
//ณ mv_par06 - Curso Padrao ate    ?                             ณ
//ณ mv_par07 - Tipo                ?                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//monta a query de select com os parametros 
cQuery := "SELECT DISTINCT SUBSTR(JDU_DREGIS,1,4) AS ANO, JA3_CODLOC, JA3_DESLOC, JDU_CURSO, JAF_DESC, JDU_REGIST, JDU_NUMRA, JDU_HABILI, JA2_NOME, JA2_EMAIL, JA2_FRESID, JDU_DENTR, JA2_SEXO "
cQuery += "FROM " + RetSqlName("JAF") + " JAF INNER JOIN " + RetSqlName("JDU") + " JDU ON JAF_COD = JDU_CURSO AND JAF_VERSAO = JDU_VERSAO "
cQuery += "INNER JOIN "+RetSqlName("JBE") + " JBE ON JBE_NUMRA = JDU_NUMRA "
cQuery += "INNER JOIN "+RetSqlName("JAH") + " JAH ON JAH_CODIGO = JBE_CODCUR "
cQuery += "INNER JOIN "+RetSqlName("JA3") + " JA3 ON JA3_CODLOC = JAH_UNIDAD "
cQuery += "INNER JOIN "+RetSqlName("JA2") + " JA2 ON JA2_NUMRA = JDU_NUMRA "

cQuery += "WHERE JAF_FILIAL = '" + xFilial("JAF") + "' "
cQuery += "AND JDU_FILIAL = '" + xFilial("JDU") + "' "
cQuery += "AND JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "AND JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "AND JA3_FILIAL = '" + xFilial("JA3") + "' "
cQuery += "AND JA2_FILIAL = '" + xFilial("JA2") + "' " 

cQuery += "AND JAF.D_E_L_E_T_ = '' "
cQuery += "AND JDU.D_E_L_E_T_ = '' "
cQuery += "AND JBE.D_E_L_E_T_ = '' "
cQuery += "AND JAH.D_E_L_E_T_ = '' "
cQuery += "AND JA2.D_E_L_E_T_ = '' "
cQuery += "AND JA3.D_E_L_E_T_ = '' "

cQuery += "AND SUBSTR(JDU_DREGIS,1,4)  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
cQuery += "AND JA3_CODLOC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += "AND JDU_CURSO BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "

// Os diplomas Devem estar registrados idependentes de ter sido entregues ou nao
cQuery += "AND JDU_REGIST <> '' "

If MV_PAR07 = 1
	// Certificados entregues
	cQuery += "AND JDU_DENTR <> '' "
Else
	// Certificados NAO entregues
	cQuery += "AND JDU_DENTR = '' "
Endif

cQuery += " ORDER BY ANO, JA3_CODLOC, JDU_CURSO, JDU_NUMRA "

cQuery := ChangeQuery(cQuery)

//memowrite("ACAR315.TXT",cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)

dbSelectArea("QUERY")

SetRegua(QUERY->(RecCount()))

//Loop de Totalizador
While !QUERY->(EOF())
	nI++

	nPosAno   := aScan( aTotAno,   { |x| x[1] == QUERY->ANO} )
	nPosLocal := aScan( aTotLocal, { |x| x[1] == QUERY->JA3_CODLOC} )
	nPosCurso := aScan( aTotCurso, { |x| x[1] == QUERY->JDU_CURSO} )

	//posicoes nos arrays totalizadores
	//array[nI][1] = codigo
	//array[nI][2] = quantidade total registros para esse codigo
	//array[nI][3] = quantidade de sexo Masculino para esse codigo
	//array[nI][4] = quantidade de sexo Feminino para esse codigo
				
	If nPosAno == 0
		aadd( aTotAno, { QUERY->ANO, 1, &(IIF(QUERY->JA2_SEXO = "1","1","0")), &(IIF(QUERY->JA2_SEXO = "2","1","0")) } )
    Else
		aTotAno[nPosAno][2] := aTotAno[nPosAno][2]+1
		aTotAno[nPosAno][&(IIF(QUERY->JA2_SEXO = "1","3","4"))] := aTotAno[nPosAno][&(IIF(QUERY->JA2_SEXO = "1","3","4"))]+1 
	EndIf

	If nPosLocal == 0
		aadd( aTotLocal, { QUERY->JA3_CODLOC, 1, &(IIF(QUERY->JA2_SEXO = "1","1","0")), &(IIF(QUERY->JA2_SEXO = "2","1","0"))} )
    Else
		aTotLocal[nPosLocal][2] := aTotLocal[nPosLocal][2]+1
		aTotLocal[nPosLocal][&(IIF(QUERY->JA2_SEXO = "1","3","4"))] := aTotLocal[nPosLocal][&(IIF(QUERY->JA2_SEXO = "1","3","4"))]+1 
	EndIf

	If nPosCurso == 0
		aadd( aTotCurso, { QUERY->JDU_CURSO, 1, &(IIF(QUERY->JA2_SEXO = "1","1","0")), &(IIF(QUERY->JA2_SEXO = "2","1","0")) } )
    Else
		aTotCurso[nPosCurso][2] := aTotCurso[nPosCurso][2]+1
		aTotCurso[nPosCurso][&(IIF(QUERY->JA2_SEXO = "1","3","4"))] := aTotCurso[nPosCurso][&(IIF(QUERY->JA2_SEXO = "1","3","4"))]+1 		
	EndIf

	QUERY->(dbSkip())
EndDo


QUERY->(dbGoTop())
While !QUERY->(EOF())

   	//Verifica o cancelamento pelo usuario...
   	If lAbortPrint
      QUERY->(dbCloseArea())	
      @nLin,00 PSAY STR0013 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   	Endif
	
	//Verifica a quebra
	If cQuebra <> QUERY->ANO+QUERY->JA3_CODLOC
	    
		If cQuebra <> ""
			//imprime o total do Ano, da Unidade e do ultimo Curso da pagina
			nPosCurso := aScan( aTotCurso, { |x| x[1] == cCurso } )
			nPosAno   := aScan( aTotAno,   { |x| x[1] == cAno } )
			nPosLocal := aScan( aTotLocal, { |x| x[1] == cLocal } )
			
			If nLin > 52 // Se a linha for maior que 52 nao caberแ as informacoes
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 5
			EndIf
			nLin += 1
			@nLin,00 PSAY STR0014 + Iif(MV_PAR07 = 1,STR0015,STR0016) + STR0017 //"TOTAL DE DIPLOMAS "###"ENTREGUES"###"NAO ENTREGUES"###" NO CURSO:    "
			@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][2]))
			nLin += 1
			@nLin,00 PSAY STR0018 //"TOTAL DE DIPLOMAS DO SEXO MASCULINO: "
			@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][3]))
			nLin += 1
			@nLin,00 PSAY STR0019 //"TOTAL DE DIPLOMAS DO SEXO FEMININO:  "
			@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][4]))
			
			If nLin > 52 // Se a linha for maior que 52 nao caberแ as informacoes
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 3
			EndIf
			nLin += 3
			@nLin,00 PSAY STR0020 + Iif(MV_PAR07 = 1,STR0015,STR0016) + STR0021 //"TOTAL DE DILOMAS "###"ENTREGUES"###"NAO ENTREGUES"###" NA UNIDADE: "
			@nLin,50 PSAY alltrim(str(aTotLocal[nPosLocal][2]))
			nLin += 1
			@nLin,00 PSAY STR0018 //"TOTAL DE DIPLOMAS DO SEXO MASCULINO: "
			@nLin,50 PSAY alltrim(str(aTotLocal[nPosLocal][3]))
			nLin += 1
			@nLin,00 PSAY STR0019 //"TOTAL DE DIPLOMAS DO SEXO FEMININO:  "
			@nLin,50 PSAY alltrim(str(aTotLocal[nPosLocal][4]))
			
			If nLin > 52 // Se a linha for maior que 52 nao caberแ as informacoes
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 3
			EndIf
			nLin += 3
			@nLin,00 PSAY STR0014 + Iif(MV_PAR07 = 1,STR0015,STR0016) + STR0022 //"TOTAL DE DIPLOMAS "###"ENTREGUES"###"NAO ENTREGUES"###" NO ANO: "
			@nLin,50 PSAY alltrim(str(aTotAno[nPosAno][2]))
			nLin += 1
			@nLin,00 PSAY STR0018 //"TOTAL DE DIPLOMAS DO SEXO MASCULINO: "
			@nLin,50 PSAY alltrim(str(aTotAno[nPosAno][3]))
			nLin += 1
			@nLin,00 PSAY STR0019 //"TOTAL DE DIPLOMAS DO SEXO FEMININO:  "
			@nLin,50 PSAY alltrim(str(aTotAno[nPosAno][4])) 			
		EndIf
	
		cQuebra := QUERY->ANO+QUERY->JA3_CODLOC

      	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      	nLin := 6		  
	  	@nLin,00 PSAY STR0023 + QUERY->ANO //"ANO DE REGISTRO: "
	  	nLin += 1		  
	  	@nLin,00 PSAY STR0024 + QUERY->JA3_DESLOC //"UNIDADE: "
	  	nLin += 1
		@nLin,00 PSAY STR0025 + QUERY->JDU_CURSO +" - "+ QUERY->JAF_DESC //"CURSO: "
		nLin += 1   
	  	@nLin,000 PSAY __PrtFatLine()
		nLin += 1 
		If MV_PAR07 = 1 // 0              15        25              41      49         60             75  79  
		   	@nLin,00 PSAY STR0026 //"No. DO REGISTRO          MATRICULA       HABILI  NOME                          DT. ENTREGUE "
		Else            // 0              15        25              41      49         60             75  79         90                108     116
		   	@nLin,00 PSAY STR0027 //"No. DO REGISTRO          MATRICULA       HABILI  NOME                          EMAIL                                TELEFONE"
		Endif
		nLin += 1
	  	@nLin,000 PSAY __PrtThinLine()
		nLin += 1		
		//pega o novo codigo do curso
		cCurso := QUERY->JDU_CURSO		

	Else                 
	   	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 6
		EndIf
		
		If cCurso <> QUERY->JDU_CURSO

			//imprime o total do curso anterior cCurso
			nPosCurso := aScan( aTotCurso, { |x| x[1] == cCurso } )
		    nLin += 1
		    @nLin,00 PSAY STR0014 + Iif(MV_PAR07 = 1,STR0015,STR0016) + STR0028 //"TOTAL DE DIPLOMAS "###"ENTREGUES"###"NAO ENTREGUES"###" NO CURSO: "
			@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][2]))
   		    nLin += 1
		    @nLin,00 PSAY STR0018 //"TOTAL DE DIPLOMAS DO SEXO MASCULINO: "
			@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][3]))
   		    nLin += 1
		    @nLin,00 PSAY STR0019 //"TOTAL DE DIPLOMAS DO SEXO FEMININO:  "
			@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][4]))   		    
   		    nLin += 1

			//pega o novo codigo do curso
			cCurso := QUERY->JDU_CURSO
			
			nLin += 1		
			@nLin,00 PSAY STR0025 + QUERY->JDU_CURSO +" - "+ QUERY->JAF_DESC //"CURSO: "
			nLin += 1   
		  	@nLin,000 PSAY __PrtFatLine()
			nLin += 1   
			If MV_PAR07 = 1 // 0              15        25              41      49         60             75  79  
			   	@nLin,00 PSAY STR0026 //"No. DO REGISTRO          MATRICULA       HABILI  NOME                          DT. ENTREGUE "
			Else            // 0              15        25              41      49         60             75  79         90                108     116
			   	@nLin,00 PSAY STR0027 //"No. DO REGISTRO          MATRICULA       HABILI  NOME                          EMAIL                                TELEFONE"
			Endif
			nLin += 1
		  	@nLin,000 PSAY __PrtThinLine()
			nLin += 1			
	    EndIf

	    @nLin,00 PSAY QUERY->JDU_REGIST
	    @nLin,25 PSAY QUERY->JDU_NUMRA
	    @nLin,41 PSAY QUERY->JDU_HABILI	    
		@nLin,49 PSAY SubStr(ALLTRIM(QUERY->JA2_NOME),1,18)
		If MV_PAR07 = 1
			@nLin,79 PSAY SUBSTR(QUERY->JDU_DENTR,7,2)+"/"+SUBSTR(QUERY->JDU_DENTR,5,2)+"/"+SUBSTR(QUERY->JDU_DENTR,1,4)
		Else
			@nLin,79 PSAY substr(QUERY->JA2_EMAIL,1,35)
			@nLin,116 PSAY substr(alltrim(QUERY->JA2_FRESID),1,13)
		EndIf
		nLin += 1   
		
		cAno   := QUERY->ANO
		cLocal := QUERY->JA3_CODLOC

	   QUERY->(dbSkip()) // Avanca o ponteiro do registro no arquivo	
	Endif
EndDo 


If nI > 0
	//imprime o total do Ano, da Unidade e do ultimo Curso da pagina
	nPosCurso := aScan( aTotCurso, { |x| x[1] == cCurso } )
	nPosAno   := aScan( aTotAno,   { |x| x[1] == cAno } )
	nPosLocal := aScan( aTotLocal, { |x| x[1] == cLocal } )
	
	If nLin > 52 // Se a linha for maior que 52 nao caberแ as informacoes
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 5
	EndIf
	nLin += 1
	@nLin,00 PSAY STR0014 + Iif(MV_PAR07 = 1,STR0015,STR0016) + STR0028 //"TOTAL DE DIPLOMAS "###"ENTREGUES"###"NAO ENTREGUES"###" NO CURSO: "
	@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][2]))
	nLin += 1
	@nLin,00 PSAY STR0018 //"TOTAL DE DIPLOMAS DO SEXO MASCULINO: "
	@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][3]))
	nLin += 1
	@nLin,00 PSAY STR0019 //"TOTAL DE DIPLOMAS DO SEXO FEMININO:  "
	@nLin,50 PSAY alltrim(str(aTotCurso[nPosCurso][4]))   		    
	
	If nLin > 52 // Se a linha for maior que 52 nao caberแ as informacoes
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 3
	EndIf
	nLin += 3
	@nLin,00 PSAY STR0020 + Iif(MV_PAR07 = 1,STR0015,STR0016) + STR0021 //"TOTAL DE DILOMAS "###"ENTREGUES"###"NAO ENTREGUES"###" NA UNIDADE: "
	@nLin,50 PSAY alltrim(str(aTotLocal[nPosLocal][2]))
	nLin += 1
	@nLin,00 PSAY STR0018 //"TOTAL DE DIPLOMAS DO SEXO MASCULINO: "
	@nLin,50 PSAY alltrim(str(aTotLocal[nPosLocal][3]))
	nLin += 1
	@nLin,00 PSAY STR0019 //"TOTAL DE DIPLOMAS DO SEXO FEMININO:  "
	@nLin,50 PSAY alltrim(str(aTotLocal[nPosLocal][4]))   		    
	
	If nLin > 52 // Se a linha for maior que 52 nao caberแ as informacoes
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 3
	EndIf
	nLin += 3
	@nLin,00 PSAY STR0014 + Iif(MV_PAR07 = 1,STR0015,STR0016) + STR0022 //"TOTAL DE DIPLOMAS "###"ENTREGUES"###"NAO ENTREGUES"###" NO ANO: "
	@nLin,50 PSAY alltrim(str(aTotAno[nPosAno][2]))
	nLin += 1
	@nLin,00 PSAY STR0018 //"TOTAL DE DIPLOMAS DO SEXO MASCULINO: "
	@nLin,50 PSAY alltrim(str(aTotAno[nPosAno][3]))
	nLin += 1
	@nLin,00 PSAY STR0019 //"TOTAL DE DIPLOMAS DO SEXO FEMININO:  "
	@nLin,50 PSAY alltrim(str(aTotAno[nPosAno][4]))   		    
EndiF


QUERY->(dbCloseArea())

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