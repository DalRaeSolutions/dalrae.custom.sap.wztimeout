const cds = require('@sap/cds')

module.exports = class CatalogService extends cds.ApplicationService { init() {

  // Sample actions for timeout issue
  this.on('READ', 'Books', async req => {
    return [
        { ID: 201, title: 'Book 201' },
        { ID: 202, title: 'Book 202' },
        { ID: 203, title: 'Book 203' },
      ]
  })

  // Sample actions for timeout issue
  this.on('actionSuccess', async req => {
    req.info({ message: 'Success' })
    return true
  })

  this.on('actionTimeout', async (req) => {
    const { data :{ timeout } } = req;
    await new Promise(resolve => setTimeout(resolve, timeout))
    req.info({ message: 'Success' })
    return true
  })

  // Delegate requests to the underlying generic service
  return super.init()
}}
