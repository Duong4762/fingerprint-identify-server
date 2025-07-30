abstract class Mapper<Entity,Domain>{
  Entity entityFromDomain(Domain domain);
  Domain domainFromEntity(Entity entity);
}
