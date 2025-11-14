#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 13/12/02

User Function PETR65()        // incluido pelo assistente de conversao do AP6 IDE em 13/12/02

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP6 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("AREAANT,CTES,CTESFRETE,CNFORIGPET,A,CNF")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR65   ³ Autor ³ Nilza                 ³ Data ³ 16.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ ExecBlock utilizado para pedir o n. da NF no caso de ser   ³±±
±±³          ³ frete.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

AreaAnt := Alias()
nPosTes := AScan(aHeader,{ |x| alltrim(x[2])=="D1_TES"})
cTes      :=aCols[n,nPosTes]
cTesFrete := GetMV("MV_TESFRET")

If cTes $ cTesFrete
   cNFOrigPet := Space(6)
   If AllTrim(SX7->X7_CDOMIN) == 'D1_TES'

      //DrawAdvWindow("NF Original",11,17,13,65)
      //@ 12,21 Say "Entre com a NF de Saida: " Get cNFOrigPet
      //Read
      @ 150,10 to 250,280 DIALOG JanelaNF TITLE "NF Original"
      @ 012,010 SAY "Entre com a NF de Saida "
      @ 012,080 GET cNFOrigPet
      @ 32,100 BMPBUTTON TYPE 1 ACTION Close(JanelaNF)
      ACTIVATE DIALOG JanelaNF CENTERED

      dbSelectArea("SF2")
      dbSetOrder(1)
      If dbSeek(xFilial()+cNFOrigPet)
         If F2_TPFRETE == "F"
            Alert("NF com Tipo de Frete FOB !")
            cTes := "   "
            a := GetMV("MV_NFSAIDA")
            RecLock("SX6",.f.)
            Replace X6_CONTEUDO with Space(6)
            MsUnlock()
         ElseIf !Empty(F2_NFCONHE)
            Alert("Ja ha um conhecimento para esta NF. Conhecimento n.: "+F2_NFCONHE+" em "+Transf(F2_DTCONHE,"@B"))
            cTes := "   "
            a := GetMV("MV_NFSAIDA")
            RecLock("SX6",.f.)
            Replace X6_CONTEUDO with Space(6)
            MsUnlock()
         Else
            dbSelectArea("SA4")
            dbSeek(xFilial()+SF2->F2_TRANSP)
            If Left(SA4->A4_CGC,8) <> Left(SA2->A2_CGC,8)
               Alert("Transportadora nao confere com a da NF de Saida!")
               cTes := "   "
               a := GetMV("MV_NFSAIDA")
               RecLock("SX6",.f.)
               Replace X6_CONTEUDO with Space(6)
               MsUnlock()
            Else
               a := GetMV("MV_NFSAIDA")
               RecLock("SX6",.f.)
               Replace X6_CONTEUDO with cNFOrigPet
               MsUnlock()
            Endif
         Endif
      Else
         Alert("NF nao encontrada!")
         cTes := "   "
         a := GetMV("MV_NFSAIDA")
         RecLock("SX6",.f.)
         Replace X6_CONTEUDO with Space(6)
         MsUnlock()
      Endif
   Endif
Endif

dbSelectArea(AreaAnt)

If AllTrim(SX7->X7_CDOMIN) == "D1_TES"
// Substituido pelo assistente de conversao do AP6 IDE em 13/12/02 ==>    __return(cTes)
Return(cTes)        // incluido pelo assistente de conversao do AP6 IDE em 13/12/02
Else
   cNF := GetMV("MV_NFSAIDA")
// Substituido pelo assistente de conversao do AP6 IDE em 13/12/02 ==>    __return(cNF)
Return(Ctes)     // incluido pelo assistente de conversao do AP6 IDE em 13/12/02
Endif

