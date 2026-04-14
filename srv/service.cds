using { zfullstack as my } from '../db/schema.cds';

@path : '/service/zfullstackService'
service zfullstackService
{
    @cds.redirection.target
    @odata.draft.enabled
    entity sales as
        projection on my.sales;

    @cds.redirection.target
    @odata.draft.enabled
    entity migitations as
        projection on my.migitations;
}

annotate zfullstackService with @requires :
[
    'authenticated-user'
];
