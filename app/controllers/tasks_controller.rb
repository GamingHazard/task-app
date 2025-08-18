class TasksController < ApplicationController
  def index
     @tasks = Task.all.order(created_at: :desc)
     @done_tasks = Task.where(status: "done").order(updated_at: :desc)
     @deleted_tasks = Task.where(status: "deleted").order(updated_at: :desc)
     @cancelled_tasks = Task.where(status: "cancelled").order(updated_at: :desc)
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    if @task.save
      redirect_to root_path, notice: 'Task was successfully created.'
    else
      render :index
    end
  end



def start
  ongoing_task = Task.find_by(status: "in_progress") # gets just one, or nil

  if ongoing_task
    redirect_to root_path, alert: "Task '#{ongoing_task.name}' is already in progress, finish/cancel it to start another task!"
  else
    @task = Task.find(params[:id])
    if @task.update(status: "in_progress")
      redirect_to root_path, notice: "Task '#{@task.name}' is now in progress."
    else
      redirect_to root_path, alert: "Failed to update task."
    end
  end
end




def finish
  @task = Task.find(params[:id])

  if @task.update(status: "done")
    redirect_to root_path, notice: "Task '#{@task.name}' has been Finished 😊👌."
  else
    redirect_to root_path, alert: "Failed to finish the task, please try again!"
  end
end

def restore
  @task = Task.find(params[:id])

  if @task.update(status: "pending")
    redirect_to root_path, notice: "Task '#{@task.name}' has been restored."
  else
    redirect_to root_path, alert: "Failed to restore the task, please try again!"
  end
end


def cancel
  @task = Task.find(params[:id])

  if @task.status == "cancelled"
    redirect_to root_path, alert: "Task '#{@task.name}' is already cancelled."
  else
    if @task.update(status: "cancelled")
      redirect_to root_path, notice: "Task '#{@task.name}' has been cancelled."
    else
      redirect_to root_path, alert: "Failed to cancel the task."
    end
  end
end


def delete
  @task = Task.find(params[:id])

  if @task.status == "deleted"
    redirect_to root_path, alert: "Task '#{@task.name}' is already deleted."
  else
    if @task.update(status: "deleted")
      redirect_to root_path, notice: "Task '#{@task.name}' has been deleted."
    else
      redirect_to root_path, alert: "Failed to delete the task."
    end
  end
end




  def remove
    Task.find(params[:id]).destroy
    redirect_to root_path, notice: 'Task was successfully removed.'
  end


  def clear
    @tasks = Task.where(status: "done")
    if @tasks.destroy_all
      redirect_to root_path, notice: 'All done tasks have been cleared.'
    else
      redirect_to root_path, alert: 'Failed to clear tasks.'
  end 
end

    private

  def task_params
    params.require(:task).permit(:name, :priority, :status, :description)
  end

  def about
  end

  def contact
  end
end
