# Guide

The examples come from another service: the bells of a school.

## 1. The commands

| Type this | What it does |
|---|---|
| `tofu plan` | Compares the file with what exists, and lists what it would do. It changes nothing |
| `tofu apply` | Shows the plan again and waits. Type `yes`, and it happens. Type anything else, and it stops |
| `tofu -chdir=spare plan` | The same, for the service in the folder `spare` |

OpenTofu keeps a record of what exists, in `terraform.tfstate`. Never change the record by hand.

## 2. How to read a plan

The school has a bell at 8:00. Somebody adds a second one to the file. The plan says:

```
  + create

  # module.lunch_bell.terraform_data.bell will be created
  + resource "terraform_data" "bell" {
      + id     = (known after apply)
      + input  = {
          + at = "12:30"
        }
      + output = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

- **The signs:** `+` makes a thing, `~` changes a thing that stays, and `-` removes a thing. If a plan uses another sign, its top explains it.
- **Each line with `#`** names one thing, and says what will happen to it. Here it is the lunch bell. Read all of these lines.
- **The last line** counts the actions. Here it is 1 action. Add up the three numbers.
- **`output`** repeats the input. You can skip it.
- The morning bell is not in the plan, because nothing happens to it.

An action is **outside the ticket** if nobody asked for it. If the ticket asks for the lunch bell only, this plan has 0 actions outside the ticket.

## 3. A brief for an AI assistant

A brief says what you want, what must stay, and how you will check it. This one is for the bells:

> Here is a file for OpenTofu. Move the lunch bell from 12:30 to 12:45. Change only the value `at` of `lunch_bell`. The morning bell, all names and all comments stay as they are. Give me the whole file back, and list each line that you changed. I will run a plan. It must show 1 to change, 0 to add and 0 to destroy.

Under the brief, paste the whole text of the file.

Two free assistants are https://gemini.google.com (from the age of 16) and https://chatgpt.com (under 18, ask a parent or guardian first). Never paste anything private.
