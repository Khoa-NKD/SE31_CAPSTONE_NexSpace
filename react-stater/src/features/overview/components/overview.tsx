
import { UiText } from '@/components/ui/ui-text';
import PageContainer from '@/components/layout/page-container';
import { Button } from '@/components/ui/button';
import {
  Card,
  CardDescription,
  CardFooter,
  CardHeader,
  CardTitle,
  CardAction
} from '@/components/ui/card';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { AreaGraph } from './area-graph';
import { BarGraph } from './bar-graph';
import { PieGraph } from './pie-graph';
import { RecentSales } from './recent-sales';
import { Icons } from '@/components/icons';
import { Badge } from '@/components/ui/badge';

export default function OverViewPage() {
  return (
    <PageContainer>
      <div className='@container/main flex flex-1 flex-col space-y-2'>
        <div className='flex items-center justify-between'>
          <h1 className='text-2xl font-bold tracking-tight'><UiText value={"Hi, Welcome back 👋"} /></h1>
          <div className='hidden items-center space-x-2 md:flex'>
            <Button><UiText value={"Download"} /></Button>
          </div>
        </div>
        <Tabs defaultValue='overview' className='space-y-4'>
          <TabsList>
            <TabsTrigger value='overview'><UiText value={"Overview"} /></TabsTrigger>
            <TabsTrigger value='analytics' disabled><UiText value={"Analytics"} /></TabsTrigger>
          </TabsList>
          <TabsContent value='overview' className='space-y-4'>
            <div className='*:data-[slot=card]:from-primary/5 *:data-[slot=card]:to-card dark:*:data-[slot=card]:bg-card grid grid-cols-1 gap-4 *:data-[slot=card]:bg-gradient-to-t *:data-[slot=card]:shadow-xs @xl/main:grid-cols-2 @5xl/main:grid-cols-4'>
              <Card className='@container/card'>
                <CardHeader>
                  <CardDescription><UiText value={"Total Revenue"} /></CardDescription>
                  <CardTitle className='text-2xl font-semibold tabular-nums @[250px]/card:text-3xl'>
                    $1,250.00
                  </CardTitle>
                  <CardAction>
                    <Badge variant='outline'>
                      <Icons.trendingUp />
                      +12.5%
                    </Badge>
                  </CardAction>
                </CardHeader>
                <CardFooter className='flex-col items-start gap-1.5 text-sm'>
                  <div className='line-clamp-1 flex gap-2 font-medium'><UiText value={"Trending up this month "} /><Icons.trendingUp className='size-4' />
                  </div>
                  <div className='text-muted-foreground'><UiText value={"Visitors for the last 6 months"} /></div>
                </CardFooter>
              </Card>
              <Card className='@container/card'>
                <CardHeader>
                  <CardDescription><UiText value={"New Customers"} /></CardDescription>
                  <CardTitle className='text-2xl font-semibold tabular-nums @[250px]/card:text-3xl'>
                    1,234
                  </CardTitle>
                  <CardAction>
                    <Badge variant='outline'>
                      <Icons.trendingDown />
                      -20%
                    </Badge>
                  </CardAction>
                </CardHeader>
                <CardFooter className='flex-col items-start gap-1.5 text-sm'>
                  <div className='line-clamp-1 flex gap-2 font-medium'><UiText value={"Down 20% this period "} /><Icons.trendingDown className='size-4' />
                  </div>
                  <div className='text-muted-foreground'><UiText value={"Acquisition needs attention"} /></div>
                </CardFooter>
              </Card>
              <Card className='@container/card'>
                <CardHeader>
                  <CardDescription><UiText value={"Active Accounts"} /></CardDescription>
                  <CardTitle className='text-2xl font-semibold tabular-nums @[250px]/card:text-3xl'>
                    45,678
                  </CardTitle>
                  <CardAction>
                    <Badge variant='outline'>
                      <Icons.trendingUp />
                      +12.5%
                    </Badge>
                  </CardAction>
                </CardHeader>
                <CardFooter className='flex-col items-start gap-1.5 text-sm'>
                  <div className='line-clamp-1 flex gap-2 font-medium'><UiText value={"Strong user retention "} /><Icons.trendingUp className='size-4' />
                  </div>
                  <div className='text-muted-foreground'><UiText value={"Engagement exceed targets"} /></div>
                </CardFooter>
              </Card>
              <Card className='@container/card'>
                <CardHeader>
                  <CardDescription><UiText value={"Growth Rate"} /></CardDescription>
                  <CardTitle className='text-2xl font-semibold tabular-nums @[250px]/card:text-3xl'>
                    4.5%
                  </CardTitle>
                  <CardAction>
                    <Badge variant='outline'>
                      <Icons.trendingUp />
                      +4.5%
                    </Badge>
                  </CardAction>
                </CardHeader>
                <CardFooter className='flex-col items-start gap-1.5 text-sm'>
                  <div className='line-clamp-1 flex gap-2 font-medium'><UiText value={"Steady performance increase "} /><Icons.trendingUp className='size-4' />
                  </div>
                  <div className='text-muted-foreground'><UiText value={"Meets growth projections"} /></div>
                </CardFooter>
              </Card>
            </div>
            <div className='grid grid-cols-1 gap-4 @5xl/main:grid-cols-7'>
              <div className='@5xl/main:col-span-4'>
                <BarGraph />
              </div>
              <Card className='@5xl/main:col-span-3'>
                <RecentSales />
              </Card>
              <div className='@5xl/main:col-span-4'>
                <AreaGraph />
              </div>
              <div className='@5xl/main:col-span-3'>
                <PieGraph />
              </div>
            </div>
          </TabsContent>
        </Tabs>
      </div>
    </PageContainer>
  );
}
