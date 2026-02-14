from typing import cast

from robot.api.deco import library, keyword
from robot.libraries.BuiltIn import BuiltIn
from SeleniumLibrary import SeleniumLibrary


@library
class Shop:

    def __init__(self):
        self.selLib: SeleniumLibrary = cast(SeleniumLibrary, BuiltIn().get_library_instance('SeleniumLibrary'))

    @keyword
    def hello_world(self):
        print("Hello World")

    @keyword
    def add_item_to_cart_and_checkout(self, product_list):
        # ${elements} = Get
        # Webelements    ${Items_Titles}
        i = 1
        product_titles = self.selLib.get_webelements("css:.card-title")
        for product_title in product_titles:
            if product_title.text in product_list:
                self.selLib.click_button("xpath:(//div[@class='card-footer'])["+str(i)+"]/button")
            i = i + 1

        # self.selLib.scroll_element_into_view("xpath://a[contains(text(), 'Checkout')]")
        self.selLib.click_element("xpath://a[contains(text(), 'Checkout')]")
