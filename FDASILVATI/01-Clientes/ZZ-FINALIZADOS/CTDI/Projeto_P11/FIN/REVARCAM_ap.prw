#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 06/12/16
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"     
#INCLUDE "TOTVS.CH" 
#INCLUDE "RWMAKE.CH"
#INCLUDE "TCUSTOMREPORT.CH"

User Function REVARCAM()        // incluido pelo assistente de conversao do AP6 IDE em 06/12/16

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Declaracao de variaveis utilizadas no programa atraves da funcao    ≥
//≥ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ≥
//≥ identificando as variaveis publicas do sistema utilizadas no codigo ≥
//≥ Incluido pelo assistente de conversao do AP6 IDE                    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

SetPrvt("CPERG,CDESC1,CDESC2,CDESC3,CPICT,TAMANHO")
SetPrvt("NOMEPROG,ARETURN,TITULO,NLIN,CABEC2,CABEC1")
SetPrvt("WNREL,CSTRING,NTIPO,M_PAG,CQUERY,CPATH")
SetPrvt("CMONTATXT,CQUERYP,CORDEM,BNEWPAGE,CNOMEARQ,NHANDLE")
SetPrvt("AHELP1,")

// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 06/12/16 ==> #INCLUDE "PROTHEUS.CH"
// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 06/12/16 ==> #INCLUDE "TOPCONN.CH"     
// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 06/12/16 ==> #INCLUDE "TOTVS.CH" 
// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 06/12/16 ==> #INCLUDE "RWMAKE.CH"
// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 06/12/16 ==> #INCLUDE "TCUSTOMREPORT.CH"
 

/*
+---------------------------------------------------------------------------+
| Programa  : MNTR14     |    Autor  : Alex Schneider   | Data : 26/04/13   |
+---------------------------------------------------------------------------+
| Objetivo  : Imprimir e exportar VariaÁ„o Cambial Realizada                |
+---------------------------------------------------------------------------+
| DescriÁ„o : Relatorio de VariaÁ„o Cambial Realizada                       |
+---------------------------------------------------------------------------+
|   Autor   |   Data     |             DescriÁ„o da AlteraÁ„o               | 
+---------------------------------------------------------------------------+
|                                                                           |
+---------------------------------------------------------------------------+
*/ 


Return(nil)        // incluido pelo assistente de conversao do AP6 IDE em 06/12/16

// Substituido pelo assistente de conversao do AP6 IDE em 06/12/16 ==> User Function REVARCAM()
//User Function REVARCAM()
TCUSTOMREPORT ACTIVATE
RETURN(REVARCAM())
 
//MsgAlert("Criar pasta no diretorio c:\Relato, para salvar o arquivo excel!")
     
 cPerg           := Padr("VARCAM",len(SX1->X1_GRUPO)," ")  
 cDesc1          := "Verificar se existe a pasta Relato em C:\ pois o excel ser· salvo"
 cDesc2          := "na pasta informada C:\Relato"
 cDesc3          := "CONFORME PARAMETROS INFORMADOS. "
 cPict           := ""
 tamanho         := "G"
 nomeprog        := "VARCAMREAL" //  impressao no cabecalho
 aReturn         := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
 titulo          := "VARIA«√O CAMBIAL"
 nLin            := 80
 Cabec2          := ""
 Cabec1          := ""
 wnrel           := "VARCAM" //nome para impressao em disco
 cString         := ""
 nTipo           := 15       // usado na fun√ß√£o bNewPage
 m_pag           := 01       // Inicio pagina 
 cQuery          := ""
 cPath           := "C:\Relato\"  
 cMontaTxt       := ""
 cQueryP     := "" 
 cOrdem      := ""
 cPerg       := "VARCAM" 

 // Neste relatorio ser√£o impressos todos os bens, 
 //por isso este pergunte √© somente um exemplo ilustrativo, 
 //ou seja, n√£o esta sendo utilizado realmente
 ValidPerg()
 Pergunte(cPerg,.F.) 

 wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,,.T.,Tamanho,,.T.)

 If nLastKey == 27
  Return
 Endif

 SetDefault(aReturn,cString)

 If nLastKey == 27
 Return
 Endif

 //Inicializa os codigos de caracter da impressora
 nTipo := IIF(aReturn[4]==1,15,18) 

 // RPTSTATUS monta janela com a regua de processamento.
 RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo) 

Return 


//////////////////////////////////////////////////////////////////////////
// RunReport: Monta o relatorio
//////////////////////////////////////////////////////////////////////////
// Substituido pelo assistente de conversao do AP6 IDE em 06/12/16 ==> Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,cPath) 
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,cPath)


 // Bloco de codigo executado para inserir nova p√°gina
 bNewPage := {|| Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), nLin:=7}
 
  //01234567890123456789012345678901234567890
          //         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15       16        17        18        19        20        21        22
          //123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345 
 Cabec1 := "NUMERO    NOME FORNECEDOR      EMISSAO    VENCTO     VALOR            MOEDA TAXA MOEDA  VALOR REAL	     DT BAIXA   VALOR BAIXADO  NUM BAIXA DT M BANC  VALOR MOEDA 2 TAXA MOEDA  VALOR	            VALOR CORRE«AO	  MT BAIXA"    
 cMontaTxt += "NUMERO;NOME FORNECEDOR;EMISSAO;VENCTO;VALOR;MOEDA;TAXA MOEDA;VALOR REAL;DATA BAIXA;VALOR BAIXADO;NUMERO BAIXA;DATA MOV BANCARIO;VALOR MOEDA 2;TAXA MOEDA;VALOR;VALOR CORRE«AO;MOTIVO BAIXA" + CRLF                  
 // Exemplo de query para consulta ao banco
cQueryP := "SELECT " 
cQueryP += "SE2.E2_NUM, " 
cQueryP += "SE2.E2_NOMFOR, " 
cQueryP += "SE2.E2_EMISSAO, " 
cQueryP += "SE2.E2_VENCTO, " 
cQueryP += "SE2.E2_VALOR, " 
cQueryP += "SE2.E2_MOEDA, " 
cQueryP += "SE2.E2_TXMOEDA, " 
cQueryP += "SE2.E2_VLCRUZ, " 
cQueryP += "SE2.E2_BAIXA, " 
cQueryP += "SE2.E2_VALLIQ, " 
cQueryP += "SE5.E5_NUMERO, " 
cQueryP += "SE5.E5_DATA, " 
cQueryP += "SE5.E5_VLMOED2, "
cQueryP += "SE5.E5_TXMOEDA, " 
cQueryP += "SE5.E5_VALOR, " 
cQueryP += "SE5.E5_VLCORRE, " 
cQueryP += "SE5.E5_MOTBX " 
cQueryP += "FROM " 
cQueryP += RetSqlName("SE2")+" SE2, "  
cQueryP += RetSqlName("SE5")+" SE5 "
cQueryP += "WHERE " 
cQueryP += "SE2.E2_FILIAL = SE5.E5_FILIAL AND " 
cQueryP += "SE2.E2_NUM = SE5.E5_NUMERO AND "
cQueryP += "SE2.E2_BAIXA = SE5.E5_DATA AND "
cQueryP += "SE2.E2_PARCELA = SE5.E5_PARCELA AND "
cQueryP += "SE2.E2_MOEDA = '"+ mv_par01 + "' AND "
cQueryP += "SE2.E2_BAIXA BETWEEN '"+ Dtos(mv_par02) + "' AND '"+ Dtos(mv_par03) + "' AND "
cQueryP += "SE2.D_E_L_E_T_ <> '*' AND "
cQueryP += "SE5.D_E_L_E_T_ <> '*' AND "
cQueryP += "SE5.E5_SITUACA <> 'C' AND "
cQueryP += "SE5.E5_TIPODOC <> 'CM' "

 TCQUERY cQueryP NEW ALIAS "TRBCPK" 
  
 // Salto de P√°gina
 //nLin = 2
 IIF(nLin > 70, EVAL(bNewPage),)
 nLin++

 // Sele√ß√£o da tabela temporaria criada pela consulta 
 //DbSelectArea("TRBCPK")
 TRBCPK->(DbGotop())
 
 While !Eof()

 // Salto de P√°gina
 IIF(nLin > 70, EVAL(bNewPage),)  
 
 // imprime na visualiza√ßao do relatorio
// @nlin, 001 PSAY TRBCPK->T9_CODBEM  
// @nlin, 014 PSAY TRBCPK->T9_NOME 
 @nLin, 001 PSAY TRBCPK->E2_NUM 
 @nLin, 011 PSAY TRBCPK->E2_NOMFOR 
 @nLin, 032 PSAY Stod(TRBCPK->E2_EMISSAO) 
 @nLin, 043 PSAY Stod(TRBCPK->E2_VENCTO) 
 @nLin, 054 PSAY TRBCPK->E2_VALOR Picture "@E 99,999,999.99"
 @nLin, 071 PSAY TRBCPK->E2_MOEDA 
 @nLin, 077 PSAY TRBCPK->E2_TXMOEDA Picture "@E 999.9999" 
 @nLin, 089 PSAY TRBCPK->E2_VLCRUZ Picture "@E 99,999,999.99"
 @nLin, 106 PSAY Stod(TRBCPK->E2_BAIXA) 
 @nLin, 117 PSAY TRBCPK->E2_VALLIQ Picture "@E 99,999,999.99"
 @nLin, 132 PSAY TRBCPK->E5_NUMERO 
 @nLin, 142 PSAY Stod(TRBCPK->E5_DATA) 
 @nLin, 154 PSAY TRBCPK->E5_VLMOED2 Picture "@E 99,999,999.99"
 @nLin, 168 PSAY TRBCPK->E5_TXMOEDA Picture "@E 999.9999" 
 @nLin, 180 PSAY TRBCPK->E5_VALOR Picture "@E 99,999,999.99"
 @nLin, 198 PSAY TRBCPK->E5_VLCORRE Picture "@E 99,999,999.99"
 @nLin, 216 PSAY TRBCPK->E5_MOTBX
 nLin++ // soma mais uma linha

 // guarda informa√ß√£o em string para gravar o arquivo .csv
 //cMontaTxt += TRBCPK->T9_CODBEM + ";"
 //cMontaTxt += TRBCPK->T9_NOME + ";"
 
 cMontaTxt += TRBCPK->E2_NUM + ";"
 cMontaTxt += TRBCPK->E2_NOMFOR + ";" 
 cMontaTxt += DtoC(Stod(TRBCPK->E2_EMISSAO)) + ";"
 cMontaTxt += DtoC(Stod(TRBCPK->E2_VENCTO)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E2_VALOR)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E2_MOEDA)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E2_TXMOEDA)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E2_VLCRUZ)) + ";"
 cMontaTxt += DtoC(Stod(TRBCPK->E2_BAIXA)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E2_VALLIQ)) + ";"
 cMontaTxt += TRBCPK->E5_NUMERO + ";"
 cMontaTxt += DtoC(Stod(TRBCPK->E5_DATA)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E5_VLMOED2)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E5_TXMOEDA)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E5_VALOR)) + ";"
 cMontaTxt += ALLTRIM(Str(TRBCPK->E5_VLCORRE)) + ";"
 cMontaTxt += TRBCPK->E5_MOTBX+ ";"
 cMontaTxt += CRLF // Salto de linha para .csv (excel)  
 dbSkip()   // pr√≥xima linha

 Enddo

 dbCloseArea("TRBCPK") // finaliza sele√ß√£o da area

 // Chama a fun√ß√£o que gera o arquivo csv com os dados.
 criaCSV()


 // Finaliza a execucao do relatorio...
 SET DEVICE TO SCREEN
  
 // Se impressao em disco, chama o gerenciador de impressao...
 If aReturn[5]==1
 dbCommitAll()
 SET PRINTER TO
 OurSpool(wnrel) // gerenciador de impress√£o do Siga
 Endif
 
 //Descarrega spool de impress√£o.
 //Ap√≥s os comandos de impress√£o as informa√ß√µes ficam armazenadas no 
 //spool e s√£o descarregadas em seus destinos atrav√©s da fun√ß√£o  Ms_Flush()


return



////////////////////////////////////////////////////////////////////////
// Exportando dados para planilha 
////////////////////////////////////////////////////////////////////////
// Substituido pelo assistente de conversao do AP6 IDE em 06/12/16 ==> Static Function criaCSV()
Static Function criaCSV()

 // Nome do arquivo criado, o nome √© composto por uma descri√ß√£o 
 //a data e a hora da cria√ß√£o, para que n√£o existam nomes iguais
 cNomeArq := "VARIACAO_CAMBIAL_"+SubStr(DtoS(date()),7,2)+"_"+SubStr(DtoS(date()),5,2)+"_"+SubStr(DtoS(date()),1,4)+SubStr(Transform(Time(),"@E 99999999"),1,2)+SubStr(Transform(Time(),"@E 99999999"),4,2)+SubStr(Transform(Time(),"@E 99999999"),6,2)+"_.csv"

 // criar arquivo texto vazio a partir do root path no servidor
 nHandle := FCREATE("C:\Relato\" + cNomeArq)                                                                                                                                                                                            
 
 FWrite(nHandle,cMontaTxt)

 // encerra grava√ß√£o no arquivo
 FClose(nHandle)

 MsgAlert("Relatorio salvo em: "+"C:\Relato\VARIACAO_CAMBIAL_"+SubStr(DtoS(date()),7,2)+"_"+SubStr(DtoS(date()),5,2)+"_"+SubStr(DtoS(date()),1,4)+"_"+Transform(Time(),"@E 99999999")+".csv")

return

       

///////////////////////////////////////////////////////////////////////
// ValidPerg: Parametros para gera√ß√£o do relatorio √© apenas um exemplo 
//////////////////////////////////////////////////////////////////////
// Substituido pelo assistente de conversao do AP6 IDE em 06/12/16 ==> Static Function ValidPerg
Static Function ValidPerg()

 Local aHelp1  := {"Informe os parametros     ","  "," "}
 PutSx1( cPerg, "01","MOEDA               ","","","mv_ch1","C",6,0,0,"G","","ST9","","","mv_par01","","","","","","","","","","","","","","","","",aHelp1,aHelp1,aHelp1)
 PutSx1( cPerg, "02","DATA DE:            ","","","mv_ch1","D",8,0,0,"G","","ST9","","","mv_par02","","","","","","","","","","","","","","","","",aHelp1,aHelp1,aHelp1)
 PutSx1( cPerg, "03","DATA ATE:           ","","","mv_ch1","D",8,0,0,"G","","ST9","","","mv_par03","","","","","","","","","","","","","","","","",aHelp1,aHelp1,aHelp1)
 

Return(nil)        // incluido pelo assistente de conversao do AP6 IDE em 06/12/16

