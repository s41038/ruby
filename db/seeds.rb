electronics = Category.find_or_create_by(name: "Electronics")
clothes = Category.find_or_create_by(name: "Clothes")
home = Category.find_or_create_by(name: "Home")

Product.find_or_create_by(name: "Laptop") { |p| p.price = 3500; p.category = electronics }
Product.find_or_create_by(name: "Smartphone") { |p| p.price = 2500; p.category = electronics }
Product.find_or_create_by(name: "T-shirt") { |p| p.price = 49; p.category = clothes }
Product.find_or_create_by(name: "Hoodie") { |p| p.price = 129; p.category = clothes }
Product.find_or_create_by(name: "Lamp") { |p| p.price = 79; p.category = home }
Product.find_or_create_by(name: "Chair") { |p| p.price = 149; p.category = home }