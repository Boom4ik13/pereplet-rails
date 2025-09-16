require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      user = User.new(
        email: 'test@example.com',
        password: 'password123',
        first_name: 'John',
        last_name: 'Doe'
      )
      expect(user).to be_valid
    end

    it 'is not valid without an email' do
      user = User.new(
        password: 'password123',
        first_name: 'John',
        last_name: 'Doe'
      )
      expect(user).to_not be_valid
    end

    it 'is not valid without a first name' do
      user = User.new(
        email: 'test@example.com',
        password: 'password123',
        last_name: 'Doe'
      )
      expect(user).to_not be_valid
    end

    it 'is not valid without a last name' do
      user = User.new(
        email: 'test@example.com',
        password: 'password123',
        first_name: 'John'
      )
      expect(user).to_not be_valid
    end

    it 'is not valid with a duplicate email' do
      User.create(
        email: 'test@example.com',
        password: 'password123',
        first_name: 'John',
        last_name: 'Doe'
      )
      user = User.new(
        email: 'test@example.com',
        password: 'password123',
        first_name: 'Jane',
        last_name: 'Smith'
      )
      expect(user).to_not be_valid
    end
  end

  describe 'associations' do
    it 'has many projects' do
      association = User.reflect_on_association(:projects)
      expect(association.macro).to eq(:has_many)
    end

    it 'has many photos' do
      association = User.reflect_on_association(:photos)
      expect(association.macro).to eq(:has_many)
    end

    it 'has many orders' do
      association = User.reflect_on_association(:orders)
      expect(association.macro).to eq(:has_many)
    end
  end

  describe 'callbacks' do
    it 'generates a UUID before creation' do
      user = User.create(
        email: 'test@example.com',
        password: 'password123',
        first_name: 'John',
        last_name: 'Doe'
      )
      expect(user.id).to_not be_nil
      expect(user.id).to match(/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/)
    end
  end
end