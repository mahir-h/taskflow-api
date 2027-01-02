const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function main() {
  await prisma.task.deleteMany();
  await prisma.project.deleteMany();
  await prisma.user.deleteMany();

  const user = await prisma.user.create({
    data: {
      email: 'aroha@example.com',
      name: 'Aroha',
      projects: {
        create: [
          {
            name: 'Website relaunch',
            tasks: {
              create: [
                { title: 'Write homepage copy', priority: 1, dueDate: new Date('2027-01-10') },
                { title: 'Pick a colour palette', status: 'doing' },
                { title: 'Set up hosting', priority: 3 },
              ],
            },
          },
          {
            name: 'Move house',
            tasks: {
              create: [
                { title: 'Book a moving truck', priority: 1, dueDate: new Date('2027-01-20') },
                { title: 'Cancel old power plan', status: 'done' },
              ],
            },
          },
        ],
      },
    },
    include: { projects: true },
  });

  console.log('Seeded! Project ids:', user.projects.map(p => `${p.id} = ${p.name}`));
}

main()
  .catch(console.error)
  .finally(() => prisma.$disconnect());