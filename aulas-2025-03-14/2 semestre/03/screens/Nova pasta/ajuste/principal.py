from kivymd.app import MDApp
from kivy.lang import Builder
from kivy.uix.screenmanager import Screen, ScreenManager

# Definição das telas
class TelaPrincipal(Screen):
    def verificar_login(self):
        # Qualquer email e senha são aceitos
        self.manager.current = "controle"  # Troca para a tela de controle

class TelaControle(Screen):
    pass

# Gerenciador de telas
class Gerenciador(ScreenManager):
    pass

# Aplicação principal
class MeuApp(MDApp):
    def build(self):
        return Builder.load_file("principal.kv")

# Rodar o app
MeuApp().run()
