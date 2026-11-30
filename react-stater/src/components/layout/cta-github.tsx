
import { useUiString } from '@/components/ui/ui-text';
import { Button } from '@/components/ui/button';
import { Icons } from '@/components/icons';

export default function CtaGithub() {
  const uiCopy = useUiString();
  return (
    <Button variant='ghost' size='sm' className='group hidden sm:flex' asChild>
      <a
        aria-label={uiCopy("View on GitHub")}
        href='https://github.com/Kiranism/next-shadcn-dashboard-starter'
        rel='noopener noreferrer'
        target='_blank'
        className='dark:text-foreground transition-colors duration-300 hover:text-[#24292e] dark:hover:text-yellow-400'
      >
        <Icons.github className='transition-transform duration-300 group-hover:animate-bounce' />
      </a>
    </Button>
  );
}
