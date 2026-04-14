create table public.profiles ( --what does public.profile mean? i learnt we just make a table with table name is it like the OOP cocnept which public private tables?
  id uuid references auth.users on delete cascade not null primary key, -- what is uuid, i dont get this line in general
  full_name text,
  country text,
  address text,
  updated_at timestamp with time zone,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.profiles enable row level security; --can u explain RLS to me briefly

create policy "Users can view their own profile." on  --can u explain policies to me? is it like granting roles to users?
  for select using (auth.uid() = id); --what does auth.uid() = id mean

create policy "Users can update their own profile." on profiles
  for update using (auth.uid() = id);

--can u explain this trigger? i get that this trigger gets called automatically everytime a new user
--registers what is this syntax tho raw_user_meta_data->>column name...return new 

create or replace function public.handle_new_user() 
returns trigger as $$
begin
  insert into public.profiles (id, full_name, country, address)
  values (
    new.id,
    new.raw_user_meta_data->>'full_name',
    new.raw_user_meta_data->>'country',
    new.raw_user_meta_data->>'address'
  );
  return new;
end;
$$ language plpgsql security definer;

--what is this trigger? is there a built in procedure called public.handle_new_users() which we are calling with this trigger?
--when is this trigger getting triggered?

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();