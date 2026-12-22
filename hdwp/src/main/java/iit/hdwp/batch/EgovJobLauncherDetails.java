package iit.hdwp.batch;

import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.scheduling.quartz.QuartzJobBean;

public class EgovJobLauncherDetails extends QuartzJobBean  {

	private static Log log = LogFactory.getLog(EgovJobLauncherDetails.class);

	private RunTask runTask;

	public void setRunTask(RunTask runTask){
		this.runTask = runTask;
	}

	protected void executeInternal(JobExecutionContext context) throws JobExecutionException{
		System.err.println("11111111111111111111111");
		runTask.myWork();
	}


}
