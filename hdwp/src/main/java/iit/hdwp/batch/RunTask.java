package iit.hdwp.batch;

import iit.hdwp.batch.service.BatchJobService;
import iit.hdwp.util.egov.EgovProperties;

import java.util.Calendar;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

@Component
public class RunTask  {

	private static final Logger LOGGER = LoggerFactory.getLogger(RunTask.class);

	@Autowired
	private BatchJobService batchJobService;

	public void myWork(){

		String batchJob = EgovProperties.getProperty("Globals.batchJob");
		if("true".equals(batchJob)){
			long startTime = System.currentTimeMillis();

			try{
				batchJobService.drmDeptJob();
				batchJobService.drmPositionJob();
				batchJobService.drmRoleJob();
				batchJobService.drmUserJob();
				batchJobService.drmUser2Job();

				batchJobService.updateSmUserJob();
				batchJobService.updateNotUseUserJob();
			}catch(Exception e){
				LOGGER.debug("Batch Job Error : "+e.getMessage());
			}
			long endTime = System.currentTimeMillis();
			LOGGER.debug("Batch Job 시작 : "+formatTime(startTime));
			LOGGER.debug("Batch Job 종료 : "+formatTime(endTime));
			LOGGER.debug("Batch Job 소요 : "+(endTime- startTime)/1000.0f+"초");
		}

	}



	private String formatTime(long itime){
		Calendar c = Calendar.getInstance();
		c.setTimeInMillis(itime);
		return (c.get(Calendar.HOUR_OF_DAY)+"시 "+c.get(Calendar.MINUTE)+"분 "+c.get(Calendar.SECOND)+"초");
	}

}
