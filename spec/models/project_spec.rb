require 'rails_helper'

RSpec.describe Project, type: :model do
  let(:user) { User.create(email: 'test@example.com', password: 'password123', first_name: 'John', last_name: 'Doe') }

  describe 'validations' do
    it 'is valid with valid attributes' do
      project = user.projects.new(
        title: 'My Photobook',
        format: 'A4',
        page_count: 20
      )
      expect(project).to be_valid
    end

    it 'is not valid without a title' do
      project = user.projects.new(
        format: 'A4',
        page_count: 20
      )
      expect(project).to_not be_valid
    end

    it 'is not valid without a format' do
      project = user.projects.new(
        title: 'My Photobook',
        page_count: 20
      )
      expect(project).to_not be_valid
    end

    it 'is not valid without a page count' do
      project = user.projects.new(
        title: 'My Photobook',
        format: 'A4'
      )
      expect(project).to_not be_valid
    end

    it 'is not valid with a page count of 0' do
      project = user.projects.new(
        title: 'My Photobook',
        format: 'A4',
        page_count: 0
      )
      expect(project).to_not be_valid
    end
  end

  describe 'associations' do
    it 'belongs to user' do
      association = Project.reflect_on_association(:user)
      expect(association.macro).to eq(:belongs_to)
    end

    it 'has many photos' do
      association = Project.reflect_on_association(:photos)
      expect(association.macro).to eq(:has_many)
    end

    it 'has one order' do
      association = Project.reflect_on_association(:order)
      expect(association.macro).to eq(:has_one)
    end
  end

  describe 'enums' do
    it 'has status enum' do
      expect(Project.statuses).to include('draft', 'in_progress', 'review', 'completed', 'archived')
    end
  end

  describe 'callbacks' do
    it 'generates a UUID before creation' do
      project = user.projects.create(
        title: 'My Photobook',
        format: 'A4',
        page_count: 20
      )
      expect(project.id).to_not be_nil
      expect(project.id).to match(/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/)
    end
  end
end