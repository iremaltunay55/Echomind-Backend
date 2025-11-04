puts "Seeding Echomind API core data..."

ActiveRecord::Base.transaction do
  admin = User.find_or_initialize_by(email: "admin@echomind.app")
  admin.assign_attributes(
    first_name: "Admin",
    last_name: "User",
    role: :admin,
    password: "Password!23",
    password_confirmation: "Password!23",
    language_level: "native",
    native_language: "English"
  )
  admin.save!

  learner = User.find_or_initialize_by(email: "learner@echomind.app")
  learner.assign_attributes(
    first_name: "Learning",
    last_name: "Hero",
    role: :student,
    password: "Password!23",
    password_confirmation: "Password!23",
    language_level: "beginner",
    native_language: "Turkish",
    learning_goal: "Improve spoken English for travel and work"
  )
  learner.save!

  packages_data = [
    {
      title: "Starter Plan",
      slug: "starter-plan",
      description: "Perfect for new learners who want to build a solid foundation in English.",
      level: "beginner",
      price_cents: 1_990,
      currency: "USD",
      duration_in_days: 30,
      feature_summary: "Daily structured lessons, vocabulary drills and quick quizzes."
    },
    {
      title: "Conversation Booster",
      slug: "conversation-booster",
      description: "Focus on speaking and listening with real-life conversation scenarios.",
      level: "intermediate",
      price_cents: 3_990,
      currency: "USD",
      duration_in_days: 60,
      feature_summary: "Interactive dialogues, pronunciation practice and weekly challenges."
    },
    {
      title: "Pro Mastery",
      slug: "pro-mastery",
      description: "Advanced coaching for professionals preparing for business and academic settings.",
      level: "advanced",
      price_cents: 6_990,
      currency: "USD",
      duration_in_days: 90,
      feature_summary: "Business English, presentation coaching and writing feedback."
    }
  ]

  packages_data.each do |attrs|
    package = Package.find_or_initialize_by(slug: attrs[:slug])
    package.assign_attributes(attrs)
    package.save!

    feature_payload = case package.slug
                      when "starter-plan"
                        [
                          ["Guided daily lessons", "15-minute tasks designed for consistent progress"],
                          ["Vocabulary flashcards", "Smart spaced repetition decks"],
                          ["Weekly checkpoint quiz", "Get instant feedback on your learning"]
                        ]
                      when "conversation-booster"
                        [
                          ["Conversation labs", "Role-play real situations with audio prompts"],
                          ["Pronunciation coach", "AI feedback on speaking accuracy"],
                          ["Listening gym", "Curated podcasts with comprehension tasks"]
                        ]
                      else
                        [
                          ["Business simulations", "Pitch, negotiate and present in English"],
                          ["Writing coach", "Submit documents for expert review"],
                          ["Live masterclasses", "Join expert-led sessions twice a month"]
                        ]
                      end

    feature_payload.each_with_index do |(title, description), index|
      package.package_features.find_or_initialize_by(title:).tap do |feature|
        feature.description = description
        feature.order_index = index
        feature.save!
      end
    end
  end

  courses_data = [
    {
      title: "Beginner Foundations",
      slug: "beginner-foundations",
      level: "beginner",
      target_skill: "Essential grammar and everyday vocabulary",
      icon_url: "https://cdn.echomind.app/icons/foundations.png",
      lessons: [
        {
          title: "Greetings and Introductions",
          slug: "greetings-and-introductions",
          order_index: 0,
          objective: "Learn how to greet people and introduce yourself confidently.",
          content: <<~CONTENT,
            ### Focus phrases
            - *Hello, my name is...*
            - *Nice to meet you!*
            - *How are you?*

            Practice the dialogue and record yourself to compare pronunciation.
          CONTENT
          exercises: [
            {
              title: "Choose the Best Greeting",
              exercise_type: "multiple_choice",
              difficulty: "beginner",
              prompt: "Select the most natural greeting for the situation.",
              content: {
                scenario: "Meeting someone for the first time in the morning",
                options: [
                  "Hey dude! What's up?",
                  "Good morning, nice to meet you.",
                  "Yo! Long time no see."
                ]
              },
              answer_key: { "correct_option" => "Good morning, nice to meet you." }
            },
            {
              title: "Fill the Introduction",
              exercise_type: "fill_in_blank",
              difficulty: "beginner",
              prompt: "Type the missing phrase: 'Hello, ___ name is Maria.'",
              content: { hint: "Use a possessive adjective." },
              answer_key: { "acceptable_answers" => ["my"] }
            }
          ]
        },
        {
          title: "Talking About Daily Routines",
          slug: "talking-about-daily-routines",
          order_index: 1,
          objective: "Use the present simple tense to describe your daily habits.",
          content: <<~CONTENT,
            Focus on verbs such as *wake up*, *have breakfast*, *go to work*.
            Remember that third person singular uses **-s** (e.g., *She works in tech*).
          CONTENT
          exercises: [
            {
              title: "Verb Agreement",
              exercise_type: "multiple_choice",
              difficulty: "beginner",
              prompt: "Choose the correct sentence.",
              content: {
                options: [
                  "He go to school at 8 am.",
                  "He goes to school at 8 am.",
                  "He going to school at 8 am."
                ]
              },
              answer_key: { "correct_option" => "He goes to school at 8 am." }
            }
          ]
        }
      ]
    },
    {
      title: "Intermediate Conversations",
      slug: "intermediate-conversations",
      level: "intermediate",
      target_skill: "Speaking fluently in everyday scenarios",
      icon_url: "https://cdn.echomind.app/icons/conversations.png",
      lessons: [
        {
          title: "Ordering at a Restaurant",
          slug: "ordering-at-a-restaurant",
          order_index: 0,
          objective: "Handle restaurant conversations politely and naturally.",
          content: <<~CONTENT,
            Practice common expressions:
            - *Could I see the menu, please?*
            - *I'd like to have the grilled salmon.*
            - *Could we split the bill?*
          CONTENT
          exercises: [
            {
              title: "Polite Requests",
              exercise_type: "multiple_choice",
              difficulty: "intermediate",
              prompt: "Select the most polite way to ask the waiter for water.",
              content: {
                options: [
                  "Give me water.",
                  "Can I get water?",
                  "Could I have some water, please?"
                ]
              },
              answer_key: { "correct_option" => "Could I have some water, please?" }
            }
          ]
        }
      ]
    },
    {
      title: "Advanced Business English",
      slug: "advanced-business-english",
      level: "advanced",
      target_skill: "Professional communication and presentations",
      icon_url: "https://cdn.echomind.app/icons/business.png",
      lessons: [
        {
          title: "Pitching an Idea",
          slug: "pitching-an-idea",
          order_index: 0,
          objective: "Structure persuasive pitches with confident language.",
          content: <<~CONTENT,
            Outline:
            1. Problem statement
            2. Proposed solution
            3. Unique value
            4. Call to action
          CONTENT
          exercises: [
            {
              title: "Identify the Strong Opening",
              exercise_type: "multiple_choice",
              difficulty: "advanced",
              prompt: "Which opening hooks the audience best?",
              content: {
                options: [
                  "We have a new product I'd like to talk about.",
                  "Imagine cutting your support costs by 45% in 90 days.",
                  "Today we'll present our slide deck."
                ]
              },
              answer_key: { "correct_option" => "Imagine cutting your support costs by 45% in 90 days." }
            }
          ]
        }
      ]
    }
  ]

  courses_data.each do |course_attrs|
    lessons_attrs = course_attrs.delete(:lessons)
    course = Course.find_or_initialize_by(slug: course_attrs[:slug])
    course.assign_attributes(course_attrs)
    course.save!

    lessons_attrs.each do |lesson_attrs|
      exercises_attrs = lesson_attrs.delete(:exercises)
      lesson = course.lessons.find_or_initialize_by(slug: lesson_attrs[:slug])
      lesson.assign_attributes(lesson_attrs)
      lesson.save!

      exercises_attrs.each_with_index do |exercise_attrs, index|
        exercise = lesson.exercises.find_or_initialize_by(title: exercise_attrs[:title])
        exercise.assign_attributes(
          exercise_attrs.merge(
            order_index: index,
            estimated_time_seconds: 120
          )
        )
        exercise.save!
      end

      # Sample sentences for the first lesson only if none exist
      if lesson.slug == "greetings-and-introductions" && lesson.sentences.blank?
        [
          ["Hello, my name is Maria.", "Merhaba, benim adım Maria."],
          ["Nice to meet you!", "Tanıştığımıza memnun oldum!"],
          ["How are you?", "Nasılsınız?"]
        ].each_with_index do |(text, translation), sidx|
          lesson.sentences.create!(text:, translation:, order_index: sidx)
        end
      end
    end
  end

  puts "Seeded #{Package.count} packages, #{Course.count} courses and #{Lesson.count} lessons."
end

puts "Done."
