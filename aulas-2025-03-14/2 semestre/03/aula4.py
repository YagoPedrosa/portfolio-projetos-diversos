from kivymd.app import MDApp 
from kivy.lang import Builder
from kivy.uix.screenmanager import ScreenManager, Screen
from kivy.core.window import Window

class Principal(MDApp):
        Window.size = (340, 640)
        def build(self):
                return Builder.load_file('screens/principal.kv')
Principal().run()

class Controle(MDApp):
        Window.size = (340, 640)
        def build(self):
                return Builder.load_file('screens/controle.kv')
Controle().run()
