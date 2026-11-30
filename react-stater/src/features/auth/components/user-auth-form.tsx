
import { UiText, useUiString } from '@/components/ui/ui-text';
import { Button } from '@/components/ui/button';
import { FieldGroup } from '@/components/ui/field';
import { useAppForm } from '@/lib/form';
import { useTransition } from 'react';
import { toast } from '@/lib/toast';
import * as z from 'zod';
import GoogleSignInButton from './google-auth-button';

const formSchema = z.object({
  email: z.string().email({ message: 'Enter a valid email address' })
});

export default function UserAuthForm() {
  const uiCopy = useUiString();
  const [loading, startTransition] = useTransition();

  const form = useAppForm({
    defaultValues: {
      email: ''
    },
    validators: {
      onSubmit: formSchema
    },
    onSubmit: () => {
      startTransition(() => {
        toast.success('Signed In Successfully!');
      });
    }
  });

  return (
    <>
      <form
        className='w-full space-y-2'
        onSubmit={(e) => {
          e.preventDefault();
          form.handleSubmit();
        }}
      >
        <FieldGroup>
          <form.AppField
            name='email'
            children={(field) => (
              <field.TextField
                label='Email'
                type='email'
                placeholder={uiCopy("Enter your email...")}
                disabled={loading}
              />
            )}
          />
        </FieldGroup>
        <Button disabled={loading} className='mt-2 ml-auto w-full' type='submit'><UiText value={"Continue With Email"} /></Button>
      </form>
      <div className='relative'>
        <div className='absolute inset-0 flex items-center'>
          <span className='w-full border-t' />
        </div>
        <div className='relative flex justify-center text-xs uppercase'>
          <span className='bg-background text-muted-foreground px-2'><UiText value={"Or continue with"} /></span>
        </div>
      </div>
      <GoogleSignInButton />
    </>
  );
}
