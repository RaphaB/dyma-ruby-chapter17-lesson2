class Contact
  attr_reader :id, :first_name, :last_name, :email, :phone

  def initialize(id, first_name, last_name, email, phone)
    @id = id
    @first_name = first_name
    @last_name = last_name
    @email = email
    @phone = phone
  end

  def display
    puts "======================"
    puts "Contact ##{@id}"
    puts "Nom: #{@first_name} #{@last_name}"
    puts "Email: #{@email}"
    puts "Téléphone: #{@phone}"
    puts "======================"
  end
end

class ContactManager
  def initialize
    @contacts = []
    @next_id = 1
  end
end

def ask_user(prompt)
  print prompt
  gets.chomp
end

def display_help
  puts "- list: affiche la liste des contacts"
  puts "- add: crée un nouveau contact"
  puts "- del: supprime un contact"
  puts "- find: cherche un contact par son ID ou son nom"
  puts "- exit: quitte le programme"
end

def launch_program
  manager = ContactManager.new
  # manager.load_contacts

  display_help
end

if __FILE__ == $0
  launch_program
end
