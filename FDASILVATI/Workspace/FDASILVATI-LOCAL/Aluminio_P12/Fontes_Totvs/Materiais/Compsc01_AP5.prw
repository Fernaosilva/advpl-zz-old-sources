#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 20/04/00

User Function Compsc01()        // incluido pelo assistente de conversao do AP5 IDE em 20/04/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("LRET,NPOS1,NPOS2,NOLDINDEX,")

* AUTOR.....: Alex Wallauer
* Data......: 14/04/2000 16:20
* Uso.......: Compras  - Microsiga
* Descricao.: Validacao do campo C1_UM e C1_SEGUM
* Cliente...: Hunter Douglas

lRet:=.T.
nPos1:=Ascan(aHeader,{|x| "C1_IMPORT"  $ x[2]})
nPos2:=Ascan(aHeader,{|x| "C1_PRODUTO" $ x[2]})
nOldIndex:=SB1->(IndexOrd())
SB1->(DBSETORDER(1))
IF SB1->(DBSEEK(xFIlial()+aCols[N,nPos2])) .AND.;
   PARAMIXB == 3
      
   nPos1:=Ascan(aHeader,{|x| "C1_UM" $ x[2]})
   nPos2:=Ascan(aHeader,{|x| "C1_SEGUM" $ x[2]})
 
   If ALLTRIM(M->C1_IMPORT) == "S"
      IF SB1->B1_UM #aCols[N,nPos1]
         MSGSTOP("Primeira Unidade de medida difere da unidade do cadastro de produtos")
         lRet:=.F.
      ELSEIF SB1->B1_SEGUM #aCols[N,nPos2]
         MSGSTOP("Segunda Unidade de medida difere da unidade do cadastro de produtos")
         lRet:=.F.
      ENDIF
   ENDIF

ELSEIf ALLTRIM(aCols[N,nPos1]) == "S"
  
   IF SB1->(DBSEEK(xFIlial()+aCols[N,nPos2]))
   
      IF PARAMIXB == 1
         IF SB1->B1_UM #M->C1_UM
            MSGSTOP("Unidade de medida difere da unidade do cadastro de produtos")
            lRet:=.F.
         ENDIF
      ELSEIF PARAMIXB == 2
         IF SB1->B1_SEGUM #M->C1_SEGUM
            MSGSTOP("Unidade de medida difere da unidade do cadastro de produtos")
            lRet:=.F.
         ENDIF
      ENDIF
      
   ENDIF

ENDIF

SB1->(DBSETORDER(nOldIndex))

// Substituido pelo assistente de conversao do AP5 IDE em 20/04/00 ==> __Return(lRet)
Return(lRet)        // incluido pelo assistente de conversao do AP5 IDE em 20/04/00

