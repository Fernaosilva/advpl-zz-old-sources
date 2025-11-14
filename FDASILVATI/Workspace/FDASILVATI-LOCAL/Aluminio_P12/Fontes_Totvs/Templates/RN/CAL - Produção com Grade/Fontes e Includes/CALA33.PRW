#INCLUDE "CALA33.ch"
#INCLUDE "TOPCONN.CH"

/*
Funcao:    CALA33
Autor:     Fernando Roquete 
Data:      15.05.03 
Descricao: Validacao do ajuste de empenho
*/      

Template Function CALA33()
Local _i, _ni
      
CHKTEMPLATE("CAL")
         
_Area    := ALIAS()
_Index   := IndexOrd()            
lRet     := .T.        
_Ni      := 1
aAjuste  := {}                     

If PARAMIXB=="INC" 
   _cPlano   := &(READVAR())           
Else
   _cPlano   :=SC2->C2_Plano   
Endif        

_Plano   :=StrZero(Val(_cPlano),6)

dbSelectArea("SD4")
dbOrderNickname("SD4_PLANO")
dbSeek(xFilial("SD4")+StrZero(Val(_cPlano),6),.F.)                 
If Found()
     While ! Eof() .And. SD4->D4_Filial  ==xFilial("SD4")    .And.;
                          SD4->D4_Plano   ==StrZero(Val(_cPlano),6)
          _Regok :=.F.
          If PARAMIXB=="ALT"      
             If  ! Empty(SD4->D4_CodOri) .Or. SD4->D4_Qtdori>0
                _Regok :=.T. 
             Endif 
          Else
             _Regok :=.T.             
          Endif
        
          If _Regok
            If SubStr(SD4->D4_Cod,1,3)<>"MOD"  .And. SD4->D4_Quant >0                                 
               nPos := Ascan(aAjuste, {|aVal| aVal[1] ==SD4->D4_Cod })
               If nPos==0                                                
                   AADD(aAjuste,{SD4->D4_Cod,SD4->D4_Quant,SD4->D4_CodOri,SD4->D4_QtdOri}) 
               Else
      	           aAjuste[nPos,2] := aAjuste[nPos,2] + SD4->D4_Quant
                   aAjuste[nPos,4] := aAjuste[nPos,4] + SD4->D4_QtdOri    	         
               Endif
            Endif   
          Endif               
          
          dbSelectArea("SD4")          
          dbskip() 
    End

    aSort(aAjuste,,, { |x, y| x[1] < y[1] } )                   
   
    For _ni:=1 to Len(aAjuste)
      If _ni > Len(aCols)
         AADD(aCols,Array(Len(aHeader)+1))
         
         For _i:=1 to Len(aHeader)
             IF aHeader[_i,8] == "C"
                aCOLS[_ni][_i]    := Space(aHeader[_i,4])
             Elseif aHeader[_i,8] == "N"
                aCOLS[_ni][_i]    := 0
             Elseif aHeader[_i,8] == "D"
                aCOLS[_ni][_i]    := Ctod("  /  /  ")
             Elseif aHeader[_i,8] == "M"
                aCOLS[_ni][_i]    := ""
             Else
                aCOLS[_ni][_i]    := .F.
             Endif
         Next
         aCOLS[_ni][Len(aHeader)+1] := .F.
      Endif

      _DescSB4 :=""
      dbSelectArea("SB4")
      dbSetorder(1)
      dbSeek(xFilial("SB4")+SubStr(SubStr(aAjuste[_ni,1],1,Tamp)+Space(10),1,10),.F.)
      If Found()
         _DescSB4 :=  SubStr(SB4->B4_Desc,1,20)
      Endif     

      If PARAMIXB=="INC"      
         aCols[_ni,1] :=aAjuste[_ni,1]
         aCols[_ni,2] :=_DescSB4 
         aCols[_ni,3] :=aAjuste[_ni,2]
         aCols[_ni,4] :=Space(15)
         aCols[_ni,5] :=0
         aCols[_ni,6] :=Space(20)      
         aCols[_ni,7] :=.F.
       Else
         _DescSB4Ori :=""
         dbSelectArea("SB4")
         dbSetorder(1)
         dbSeek(xFilial("SB4")+SubStr(SubStr(aAjuste[_ni,1],1,Tamp)+Space(10),1,10),.F.)
         If Found()
            _DescSB4Ori :=  SubStr(SB4->B4_Desc,1,20)
         Endif     
         aCols[_ni,1] :=aAjuste[_ni,1]
         aCols[_ni,2] :=_DescSB4
         aCols[_ni,3] :=aAjuste[_ni,2]
         aCols[_ni,4] :=aAjuste[_ni,3]
         aCols[_ni,5] :=aAjuste[_ni,4]
         aCols[_ni,6] :=_DescSB4Ori
         aCols[_ni,7] :=.F.
       Endif   
   Next                       
  
   If PARAMIXB=="INC"   
      _oGetDados := CallMod2Obj()
      ObjectMethod(_oGetDados:oBrowse,"Refresh()")                 
   Endif   
Else 
   MsgStop(STR0001+_cPlano)    //"Plano  Nao Cadastrado: "
Endif    
   
dbSelectArea(_Area)
dbSetOrder(_Index)

RETURN(lRet)