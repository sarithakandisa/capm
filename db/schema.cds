namespace zfullstack;

entity sales
{
    key ID : UUID;
    title : String(100);
    prio : String(5);
    desc : String(100);
    impact : String;
}

entity migitations
{
    key ID : UUID;
    description : String(100);
    owner : String(100);
    timeline : String(100);
    sale : Association to one sales;
}
