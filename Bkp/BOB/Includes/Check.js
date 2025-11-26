function Dispose()
{
    if (this._updateProgress) 
        {
            this._updateProgress.dispose();
            this._updateProgress = null;}
        }
} 