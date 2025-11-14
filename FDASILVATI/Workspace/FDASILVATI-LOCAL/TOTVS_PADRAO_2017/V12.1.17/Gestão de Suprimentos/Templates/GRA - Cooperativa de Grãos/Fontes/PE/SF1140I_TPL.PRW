#Include "Protheus.ch"

Template Function SF1140I()

// Determina que os romaneios ja foram selecionados
// Variavel utilizada no rdmake CACMIA12.
If HasTemplate("COL") .And. Type("__lSelRom") <> "U"
	// Executa Template Function de Amarracao de NF X Romaneio
	If __lSelRom
		T_MT100GRV()
	EndIf
	
	__lSelRom := .F.
EndIf

Return 