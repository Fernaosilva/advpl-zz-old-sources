#INCLUDE "plsr096.ch"

#include "rwmake.ch"
#include "TOPCONN.CH"
/*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLR096    ºAutor  ³Alex Faria          º Data ³  06/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relacao dos Valores de Produto por Faixa Etaria e Adesao    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSR096()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE cString  := "BI3"
PRIVATE cDesc1   := STR0001+" " //"Listagem de Valores"
PRIVATE cDesc2   := STR0002+" X "+STR0003+" X "+STR0004+" " //"Produto"###"Faixa Etaria"###"Adesao"
PRIVATE cDesc3   := ""
PRIVATE limite   := 132
PRIVATE tamanho  := "M"
PRIVATE aReturn  := { STR0005, 1,STR0006, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE nomeprog := "PLSR096"
PRIVATE aLinha   := {}
PRIVATE nLastKey := 0
PRIVATE titulo   := STR0007+" X "+STR0003+" X "+STR0004 //"Listagem de Valores por Produto"###"Faixa Etaria"###"Adesao"
PRIVATE Cabec1   := STR0008+"           "+STR0002+"            "+STR0009 //"Operadora"###"Produto"###"Descricao do Produto"
PRIVATE cabec2   := STR0010 //"Versao do Produto"
PRIVATE cCancel  := "***** "+STR0011+" *****" //"CANCELADO PELO OPERADOR"
PRIVATE m_pag    := 1  // numero da pagina
PRIVATE pag      := 1
PRIVATE li       := 80
PRIVATE cPerg    := "PLR096"
PRIVATE wnRel    := "PLR096"
PRIVATE lAbortPrint := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AjustaSX1 / CriaSXB ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSXB096()
AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela padrao de relatorios                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel    := SetPrint(cString,nomeprog,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"",,tamanho)

If  nLastKey == 27
    Set Filter To
    Return
Endif

SetDefault(aReturn,cString)

If  nLastKey == 27
    Set Filter To
    Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Parametros com Pergunte PLR096                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("PLR096",.F.)
aOpera     := mv_par01
aProdDe    := mv_par02
aProdAte   := mv_par03
aVersaoDe  := mv_par04
aVersaoAte := mv_par05
//aUltVer    := mv_par06

//RptStatus({|| PLR096IMP() })// Substituido pelo assistente de conversao do AP5 IDE em 31/07/00 ==>     RptStatus({|| Execute(Etiqueta) })

MsAguarde( {|| PLR096IMP() }, STR0007,"", .T.) //"Listagem de Valores por Produto"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera spool de impressao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Roda(0,"","M")
Set Filter To

If  aReturn[5] == 1
	Set Printer To
	Commit
	ourspool(wnrel)    // Chamada do Spool de Impressao
Endif
MS_FLUSH()             // Libera fila de relatorios em spool
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PLR096IMP ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do corpo do relatorio                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                               
Static Function PLR096IMP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aTotPro  := 0
Local aTotVer  := 0
Local aQtd     := 0
Local aLinAtu  := 0

MsProcTxt(STR0012+" ...") //"Processado Arquivos de Produtos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa Query no arquivo BI3 - LISTAGEM DOS PRODUTOS DE SAUDE   ³
//³Listagem dos Produtos de Saude de Acordo com os Parametros      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aQuery := " SELECT BI3_VERSAO, BI3_CODINT, BI3_CODIGO, BI3_DESCRI "
aQuery += " FROM " + retsqlname("BI3")
aQuery += " WHERE "
aQuery += " BI3_CODINT =  '"+mv_par01 +"' AND "
aQuery += " BI3_CODIGO >= '"+mv_par02 +"' AND "
aQuery += " BI3_CODIGO <= '"+mv_par03 +"' AND "
aQuery += " BI3_VERSAO >= '"+mv_par04 +"' AND "
aQuery += " BI3_VERSAO <= '"+mv_par05 +"' AND "
aQuery += " D_E_L_E_T_ <> '*' "

If ! Empty(aReturn[7])
     aQuery += " AND " + ParSQL(Upper(aReturn[7]))
Endif                            

aQuery += " ORDER BY BI3_CODIGO, BI3_VERSAO "

aQuery := ChangeQuery(aQuery)
TCQUERY aQuery ALIAS "TI3" NEW

DbSelectArea("TI3")

/*
While ! TI3->(EOF())
   aCount := aCount + 1
   DbSkip()
Enddo   
*/  

TI3->(DbGotop())
//SetRegua(acount)
    
If  li >= 58
    cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
EndIf

aProduto := TI3->BI3_CODIGO

@ li,000 Psay STR0013+":" //"Operadora."
@ li,013 Psay TI3->BI3_CODINT
@ li,020 Psay STR0014+":" //"Produto."
@ li,032 Psay TI3->BI3_CODIGO
@ li,039 Psay TI3->BI3_DESCRI
li++     

aTotPro := aTotPro + 1

While ! TI3->(EOF())  
   MsProcTXT(STR0015+": "+Substr(TI3->BI3_DESCRI,1,15)) //"Imprimindo Produto."

    If Interrupcao(lAbortPrint)
       li++
       @ li,000 pSay STR0016 //"ABORTADO PELO USUARIO"
       Exit
    Endif 


   If aProduto <> TI3->BI3_CODIGO
       @ li,000 Psay STR0013+":" //"Operadora."
       @ li,013 Psay TI3->BI3_CODINT
       @ li,020 Psay STR0014+":" //"Produto."
       @ li,032 Psay TI3->BI3_CODIGO
       @ li,039 Psay TI3->BI3_DESCRI
       li++     
       aProduto := TI3->BI3_CODIGO
       aTotPro  := aTotPro + 1       
   Endif    

   aCodigo := Substr(TI3->BI3_CODINT,1,4)+Substr(TI3->BI3_CODIGO,1,4)      

   DbSelectArea("BIL")
   DbSetOrder(1)
   
   If DbSeek(xFilial()+aCodigo+TI3->BI3_VERSAO)       
//      If aUltVer = 1
//         If Alltrim(dtoc(BIL->BIL_DATFIN)) ="/  /"
        aLinAtu := li + 4
        
        If aLinAtu >= 58
         	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))        
        Endif

            @ li,000 Psay STR0017+":" //"Versao do Produto."
            @ li,020 Psay TI3->BI3_VERSAO
            @ li,025 Psay Upper(Substr(BIL->BIL_DESANT,1,45))
            @ li,071 Psay STR0018+":" //"Valid."
            @ li,079 Psay BIL->BIL_DATINI
            @ li,088 Psay STR0019 //"a"
            @ li,090 Psay BIL->BIL_DATFIN  
           li++
//         else
//           DbSelectArea("TI3")
//           DbSkip()
//           LOOP
//         Endif        
//      Else
//         @ li,000 Psay "Versao do Produto.:"
//         @ li,020 Psay TI3->BI3_VERSAO
//         @ li,025 Psay Upper(Substr(BIL->BIL_DESANT,1,45))
//         @ li,071 Psay "Valid.:"
//         @ li,079 Psay BIL->BIL_DATINI
//         @ li,088 Psay "a"
//         @ li,090 Psay BIL->BIL_DATFIN  
//         li++            
//      Endif         
   Else
      @ li,000 Psay STR0020  //"Versao nao Cadastrado no BI3"
   Endif   
   BIL->(DbCloseArea())

   aTotVer := aTotVer + 1

   If  li >= 58
     	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
   EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa Query no arquivo BB3 - VALORES DE FAIXA ETARIA          ³
//³Listagem dos Valores de Faixa Etaria de acordo com os Produtos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    xQuery := " SELECT COUNT(*) QTD FROM "+RetSqlName("BB3")
    xQuery += " WHERE "
    xQuery += " BB3_VERSAO = '"+TI3->BI3_VERSAO+"' AND "
    xQuery += " BB3_CODIGO = '"+aCodigo+"' AND " 
    xQuery += " D_E_L_E_T_ <> '*' "

    If ! Empty(aReturn[7])
        xQuery += " AND " + ParSQL(Upper(aReturn[7]))
    Endif                            
    
	xQuery := ChangeQuery(xQuery)
    TcQuery xQuery Alias "TRB" New  
    
    DbSelectArea("TRB")             
    aQtd := TRB->QTD
    TRB->(DbCloseArea())

    If aQtd > 0
       bQuery := " SELECT BB3_CODIGO, BB3_VERSAO, BB3_CODFAI, BB3_TIPUSR, "
       bQuery += " BB3_SEXO, BB3_IDAINI, BB3_IDAFIN, BB3_VALFAI "
       bQuery += " FROM "+ RetSqlname("BB3") 
       bQuery += " WHERE "
       bQuery += " BB3_VERSAO = '"+TI3->BI3_VERSAO+"' AND "
       bQuery += " BB3_CODIGO = '"+aCodigo+"' AND " 
       bQuery += " D_E_L_E_T_ <> '*' "

       If ! Empty(aReturn[7])
          bQuery += " AND " + ParSQL(Upper(aReturn[7]))
       Endif                            

        bQuery += " ORDER BY BB3_CODIGO, BB3_VERSAO,BB3_TIPUSR,BB3_SEXO, BB3_IDAINI " //AQUI
        
 		bQuery := ChangeQuery(bQuery)
        TCQUERY bQuery ALIAS "TB3" NEW

        DbSelectArea("TB3")
 
        aLinAtu := li + 5
 
        If aLinAtu >= 58
           cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))       
        Endif   

        @ li,039 Psay "---------------  "+STR0021+"  ----------------" //"VALORES POR FAIXA ETARIA"
        li++
        @ li,039 Psay STR0022+"        "+STR0023+"         "+STR0024+"                        "+STR0025 //"Dep."###"Sexo"###"Faixa"###"Valor"
        li++

        aVersao  := TI3->BI3_VERSAO
   
        While ! TB3->(EOF())     
 	      If  li >= 58
          	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
            @ li,039 Psay "---------------  "+STR0021+"  ----------------" //"VALORES POR FAIXA ETARIA"
            li++
            @ li,039 Psay STR0022+"        "+STR0023+"         "+STR0024+"                        "+STR0025 //"Dep."###"Sexo"###"Faixa"###"Valor"
            li++   
          EndIf

          @ li,040 Psay TB3->BB3_TIPUSR
          @ li,051 Psay IIf (Alltrim(TB3->BB3_SEXO) = ""," ",X3Combo("BB3_SEXO",TB3->BB3_SEXO))
          @ li,064 Psay Strzero(TB3->BB3_IDAINI,3)
          @ li,068 Psay "-"
          @ li,070 Psay Strzero(TB3->BB3_IDAFIN,3)
          @ li,088 Psay TB3->BB3_VALFAI Picture "@E 999,999.99"
      
          li++
          TB3->(DbSkip())
        Enddo              
        TB3->(DBCloseArea())
        li := li + 2
     else
        @ li,039 Psay  "---------------  "+STR0021+"  ----------------" //"VALORES POR FAIXA ETARIA"
        li++
        @li,047 Psay  STR0026 //"Nao ha Valores Cadastrados para este Nivel"
        li := li + 2
     Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa Query no arquivo BRY - VALORES DE ADESAO                ³
//³Listagem dos Valores de Adesao de Acordo com os Produtos        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    xQuery := " SELECT COUNT(*) QTD FROM "+RetSqlName("BRY")
    xQuery += " WHERE "
    xQuery += " BRY_VERSAO = '"+TI3->BI3_VERSAO+"' AND "
    xQuery += " BRY_CODIGO = '"+aCodigo+"' AND " 
    xQuery += " D_E_L_E_T_ <> '*' "

    If ! Empty(aReturn[7])
        xQuery += " AND " + ParSQL(Upper(aReturn[7]))
    Endif                            
    
	xQuery := ChangeQuery(xQuery)
    TcQuery xQuery Alias "TRB" New  
    
    DbSelectArea("TRB")             
    aQtd := TRB->QTD
    TRB->(DbCloseArea())

    If aQtd > 0
       cQuery := " SELECT BRY_CODIGO, BRY_VERSAO, BRY_CODFAI, BRY_TIPUSR, "
       cQuery += " BRY_GRAUPA, BRY_VLRADE, BRY_SEXO, BRY_IDAINI, BRY_IDAFIN "
       cQuery += " FROM "+ RetSqlName("BRY")
       cQuery += " WHERE "
       cQuery += " BRY_VERSAO = '"+TI3->BI3_VERSAO+"' AND "
       cQuery += " BRY_CODIGO = '"+aCodigo+"' AND " 
       cQuery += " D_E_L_E_T_ <> '*' "

       If ! Empty(aReturn[7])
          cQuery += " AND " + ParSQL(Upper(aReturn[7]))
       Endif                            
       cQuery +=  " ORDER BY BRY_CODIGO, BRY_VERSAO, BRY_TIPUSR, BRY_SEXO,BRY_IDAINI "  //AQUI
       
	   cQuery := ChangeQuery(cQuery)
       TcQuery cQuery Alias "TRYTRB" New
 
       DbSelectArea("TRYTRB")

       aLinAtu := li + 3 

       If aLinAtu >= 58
          cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))       
       Endif   

       @ li,039 Psay "------------------  "+STR0027+"  --------------------" //"VALORES DE ADESAO"
       li++
       @ li,039 Psay STR0022+"        "+STR0023+"         "+STR0024+"                        "+STR0025 //"Dep."###"Sexo"###"Faixa"###"Valor"
       li++
   
       While ! TRYTRB->(EOF())
          If  li >= 58
             cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
             @ li,039 Psay "------------------  "+STR0027+"  --------------------" //"VALORES DE ADESAO"
             li++
             @ li,039 Psay STR0022+"        "+STR0023+"         "+STR0024+"                        "+STR0025 //"Dep."###"Sexo"###"Faixa"###"Valor"
             li++          
          EndIf

          @ li,040 Psay TRYTRB->BRY_TIPUSR
          @ li,051 Psay IIf (Alltrim(TRYTRB->BRY_SEXO) = ""," ",X3Combo("BRY_SEXO",TRYTRB->BRY_SEXO))
          @ li,064 Psay Strzero(TRYTRB->BRY_IDAINI,3)
          @ li,068 Psay "-"
          @ li,070 Psay Strzero(TRYTRB->BRY_IDAFIN,3)
          @ li,088 Psay TRYTRB->BRY_VLRADE Picture "@E 999,999.99"     
          li++
          TRYTRB->(DbSkip())
       Enddo              
       li++
   
       TRYTRB->(DBCloseArea())
    Else
        @ li,039 Psay "------------------  "+STR0027+"  --------------------" //"VALORES DE ADESAO"
        li++
        @li,047 Psay  STR0026 //"Nao ha Valores Cadastrados para este Nivel"
        li := li + 2
     Endif
    
    TI3->(DbSkip())     
//    IncRegua() 
Enddo

TI3->(DBCloseArea())

li++ 

@ li,049 Psay Replicate("-",39)
li++
@ li,049 Psay "| "+STR0028+" = " //"Total de Produtos Impressos"
@ li,083 Psay aTotPro
@ li,087 Psay "|"
li++
@ li,049 Psay "| "+STR0029+" = " //"Total de Versoes  Impressas"
@ li,083 Psay aTotVer
@ li,087 Psay "|"
li++
@ li,049 Psay Replicate("-",39)

Return

Static Function ParSQL(cFilADV)
 
cFilADV := StrTran(cFilADV,".AND."," AND ")
cFilADV := StrTran(cFilADV,".OR."," OR ")
cFilADV := StrTran(cFilADV,"=="," = ")
cFilADV := StrTran(cFilADV,'"',"'")
cFilADV := StrTran(cFilADV,'$'," IN ")
cFilADV := StrTran(cFilADV,"ALLTRIM","  ")
 
Return(cFilADV)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³AjustaSX1 ³ Autor ³ Julio C.Guerato       ³ Data ³ 17/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o |Ajusta SX1 com as consultas padrões                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
Local cF3:="B51PLS"

SX1->(DbSetOrder(1))

//Ajusta: Produto De
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"02"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
    	SX1->X1_F3:=cF3
	    SX1->(MsUnlock())
	EndIf
EndIf

//Ajusta: Produto Ate
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"03"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
        SX1->X1_F3:=cF3
        SX1->(MsUnlock())
    EndIf
EndIf

cF3:="BFJPLS"
//Ajusta: Versão De
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
    	SX1->X1_F3:=cF3
	    SX1->(MsUnlock())
	EndIf
EndIf

//Ajusta: Versão Ate
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"05"))
    If SX1->X1_F3<>cF3
	    RecLock("SX1",.F.)
        SX1->X1_F3:=cF3
        SX1->(MsUnlock())
    EndIf
EndIf


Return                                                                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CRIASXB629ºAutor  ³Julio C.Guerato     º Data ³  17/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria Consulta SXB											  º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaSXB096()

LOCAL aSXB    := {}
LOCAL aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
LOCAL nJ      :=1
LOCAL nI      :=1  

SXB->(DbSetOrder(1))
If !SXB->(MsSeek("BFJPLS"))        
    aAdd(aSXB,{	"BFJPLS","1","01","DB","Versoes","Versiones","Versions","BIL",''})						  
    
	aAdd(aSXB,{	"BFJPLS","2","01","01","Versao","Version","Version","",""})						 
	
	aAdd(aSXB,{	"BFJPLS","4","01","01","Versao","Version","Version","BIL->BIL_VERSAO",''})				 
	aAdd(aSXB,{	"BFJPLS","4","01","02","Data Inicial","Fecha Inicial","Initial Date","BIL->BIL_DATINI",''})				 
	aAdd(aSXB,{	"BFJPLS","4","01","03","Cod Anterior","Cod Anterior","Previous Code","BIL->BIL_CODANT",''})				 
	aAdd(aSXB,{	"BFJPLS","4","01","04","Descricao","Descripcion","Description","BIL->BIL_DESANT",''})				 
	
	aAdd(aSXB,{	"BFJPLS","5","01","01","","","","BIL->BIL_VERSAO",""})						 
	
	aAdd(aSXB,{	"BFJPLS","6","01","01","","","","PLSFilTp6('BIL')",""})	
	
	dbSelectArea("SXB")
	SXB->(DbSetOrder(1))
	For nI:= 1 To Len(aSXB)
		If !SXB->(MsSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI][3]+aSXB[nI][4]))
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		Endif               
		
		For nJ:=1 To Len(aSXB[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
			EndIf
		Next nJ
		
		dbCommit()
		MsUnLock()
	Next nI
Endif

Return