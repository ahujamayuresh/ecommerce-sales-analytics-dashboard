"""Demo implementation with synthetic sample data (no company data)."""
import pandas as pd

def load_sample():
    return pd.read_csv("sample_sales.csv", parse_dates=["date"])

def channel_summary(df):
    return df.groupby("channel").agg(revenue=("revenue","sum"),units=("units","sum"),orders=("order_id","nunique")).sort_values("revenue",ascending=False)

def returns_summary(df):
    r=df[df["returned"]==1]
    return r.groupby("channel").agg(returned_units=("units","sum"),returned_value=("revenue","sum"))

def target_vs_actual(df,target):
    actual=df["revenue"].sum()
    return {"target":target,"actual":actual,"achieved_pct":round(actual/target*100,1)}

if __name__=="__main__":
    df=load_sample()
    print(channel_summary(df)); print(returns_summary(df)); print(target_vs_actual(df,1000000))
